-- =============================================================
-- PROJECT: Excel One-Click ERP Data Connector
-- FUNCTION: Consolidates Item Templates, Planning Attributes, 
--           Stock Levels, and MRP Demand for Excel Reporting.
-- =============================================================

SELECT 
    m.Part_Number,
    m.Description,

    -- 1. ITEM TEMPLATE & PLANNING ATTRIBUTES
    m.Item_Template,    -- P, SI, AI, PH, ATO, AOC, PTO, POC, KIT, SW, SA, PI
    m.Lifecycle_Status, -- ESS, GA, EOP, EOS
    m.Procurement_Type, -- AI (Active), PH (Phantom), etc.

    -- 2. INVENTORY SNAPSHOT
    inv.On_Hand_Qty AS [Actual_Stock],
    (inv.On_Hand_Qty + inv.In_Transit_Qty - inv.Allocated_Qty) AS [Available_Stock],
    inv.Safety_Stock,

    -- 3. SUPPLY & DEMAND (MRP)
    COALESCE(po.Open_PO_Qty, 0) AS [In_Transit_PO],
    COALESCE(req.Total_Demand_30D, 0) AS [MRP_Demand_30D],

    -- 4. ACTION ADVICE (Calculated Logic)
    CASE 
        WHEN m.Item_Template = 'SW' AND inv.On_Hand_Qty > 0 THEN 'Error: SW Stock'
        WHEN (inv.On_Hand_Qty + COALESCE(po.Open_PO_Qty, 0)) < req.Total_Demand_30D THEN 'CRITICAL: Shortage'
        WHEN m.Lifecycle_Status = 'EOP' AND inv.On_Hand_Qty > 0 THEN 'Risk: EOP Excess'
        ELSE 'Clear'
    END AS [Planner_Action]

FROM 
    Material_Master m
LEFT JOIN 
    Inventory_Metrics inv ON m.Part_Number = inv.Part_Number
LEFT JOIN 
    (SELECT Part_Number, SUM(Quantity) AS Open_PO_Qty FROM Purchase_Orders WHERE Status = 'Open' GROUP BY Part_Number) po 
    ON m.Part_Number = po.Part_Number
LEFT JOIN 
    (SELECT Part_Number, SUM(Required_Qty) AS Total_Demand_30D FROM Production_Requirements WHERE Plan_Date <= DATEADD(day, 30, GETDATE()) GROUP BY Part_Number) req 
    ON m.Part_Number = req.Part_Number;
