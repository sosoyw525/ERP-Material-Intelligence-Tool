#  ERP Material Attribute Intelligence Tool

###  Overview
In high-volume EMS environments , managing tens of thousands of Part Numbers (PNs) requires precise attribute control. This project provides a **SQL-driven logic engine** designed to be embedded in Excel/Power BI to audit and visualize complex ERP item templates.

###  Key Logic: The "Universal Connector"
This tool maps and reconciles 12+ critical Planning & Procurement attributes:
* **Lifecycle Management:** Tracks items from **ESS** (Early Stage) -> **GA** (Mass Prod) -> **EOP/EOL** (Phase-out).
* **Template Mapping:** Handles logical and physical item types including:
    * **AI / PI:** Active & Purchased Items
    * **PH / SW:** Phantom & Software (Non-physical assets)
    * **ATO / PTO / KIT:** Assembly & Kitting strategies
    * **POC / AOC:** Production & Admin Consumables
    * **SA / SI:** Sub-assemblies & Special Items

###  Automation Feature: Excel One-Click Refresh
The SQL script is optimized for **Excel Power Query** integration. 
* **Input:** Part Number (PN)
* **Output:** A single source of truth containing: On-hand stock, Available Qty, Open POs, and MRP Demand—all filtered by the item’s specific planning template.

###  Risk Mitigation
* **Data Integrity:** Automatically flags errors where physical stock is assigned to a **Software (SW)** or **Phantom (PH)** item.
* **Excess Prevention:** Identifies **ESS (Early Stage)** surplus before Engineering Changes (ECN) are finalized.
