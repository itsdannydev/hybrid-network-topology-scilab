# Hybrid Network Topology using Scilab (NARVAL)

This repository contains Scilab programs for creating and visualizing different **network topologies** using the **NARVAL toolbox**, along with a hybrid topology built by combining multiple basic topologies.

The work is based on reference experiments from:
https://scilab.in/lab_migration_run/141

---

## Scenario

A university campus network is designed to connect different departments and facilities using a hybrid topology:

- A **bus topology** forms the main backbone connecting administrative buildings.
- A **star topology** is used in a computer lab where multiple systems connect to a central switch.
- A **ring topology** is used in a research department for continuous communication between servers.
- A **tree topology** represents a small academic block with hierarchical connectivity.

These are integrated into a **hybrid topology with 25+ nodes** and analyzed using Scilab.

---

## Objectives

The hybrid topology program performs the following:

1. Creates and displays the hybrid topology  
2. Displays node and edge numbers  
3. Colours selected nodes and edges  
4. Prints the total number of nodes and edges  
5. Displays the number of edges connected to each node  
6. Identifies the node with the maximum connections  

---

## Output Graphs 

### Hybrid Topology Visualization 
![Topology](graph_outputs/window_index_1.png) 

--- 

### Nodes and Edges Numbered 
![Numbered Graph](graph_outputs/window_index_2.png) 

--- 

### Highlighted Nodes 
![Highlighted Nodes](graph_outputs/window_index_3.png) 

--- 

### Highlighted Edges 
![Highlighted Edges](graph_outputs/window_index_4.png) 

---

## Requirements

- Scilab 6.x (tested with v6.0.0)
- NARVAL Toolbox

Installation steps:

1. Install Scilab  
2. Open **Modules Manager**
3. Search for **NARVAL**
4. Install and restart Scilab  

---

## How to Run

1. Open Scilab
2. Navigate to the repository folder
3. Run:

```scilab
exec('hybrid_topology.sce', -1);
