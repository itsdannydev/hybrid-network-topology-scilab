clear;
clc;

// Hybrid Topology
NameOfNetwork='Hybrid Topology';
NumberOfNodes=25;

//-----------------------
// EDGE CONNECTIONS
//-----------------------

// Bus edges (1–10)
StartNodes=[1 2 3 4 5 6 7 8 9 ... //bus nodes
11 11 11 11 11 11 ...             //star nodes
17 18 19 20 21 8 ...              //ring nodes
3 22 22 22];                      //tree nodes

EndNodes=[2 3 4 5 6 7 8 9 10 ...
5 12 13 14 15 16 ...
18 19 20 21 17 17 ...
22 23 24 25];

//-----------------------
// NODE COORDINATES
//-----------------------

XCoordinates=[ ...
100 200 300 400 500 600 700 800 900 1000 ...   //bus nodes 1–10
500 400 450 550 600 350 ...                    //star nodes 11–16
800 850 950 950 850 ...                        //ring nodes 17–21
300 250 200 350];                              //tree nodes 22–25

YCoordinates=[ ...
500 500 500 500 500 500 500 500 500 500 ...
400 300 250 250 300 350 ...
300 250 250 350 350 ...
400 350 300 300];

//-----------------------
// CREATE GRAPH
//-----------------------
TopologyGraph = NL_G_MakeGraph(NameOfNetwork,NumberOfNodes,StartNodes,EndNodes,XCoordinates,YCoordinates);

//-----------------------
// DISPLAY TOPOLOGY
//-----------------------
WindowIndex=1;
NL_G_ShowGraph(TopologyGraph,WindowIndex);
xtitle("Hybrid Topology","X-Nodes","Y-Nodes");

//-----------------------
// DISPLAY NODE & EDGE NUMBERS
//-----------------------
WindowIndex=2;
NL_G_ShowGraphNE(TopologyGraph,WindowIndex);

//-----------------------
// COLOUR SOME NODES
//-----------------------
ListOfNodes=[1 5 11 17 22]; // one node forom each topology
NodeColor=30;
BorderThickness=10;
NodeDiameter=25;

WindowIndex=3;
[GraphHighlighted,NodeVector] = NL_G_HighlightNodes(TopologyGraph,ListOfNodes,NodeColor,BorderThickness,NodeDiameter,WindowIndex);

//-----------------------
// COLOUR SOME EDGES
//-----------------------
ListOfEdges=[1 5 10 17 23]; //one edge from each topology
EdgeColor=5;
EdgeWidth=4;

WindowIndex=4;
[GraphHighlighted2,NodeVector] = NL_G_HighlightEdges(TopologyGraph,ListOfEdges,EdgeColor,EdgeWidth,WindowIndex);

//-----------------------
// TOTAL NODES AND EDGES
//-----------------------
[nodes,edges]=NL_G_GraphSize(TopologyGraph);
disp("Total Nodes = "+string(nodes));
disp("Total Edges = "+string(edges));

//-----------------------
// NUMBER OF EDGES PER NODE
//-----------------------
maxEdges=0;
maxNode=0;

for i=1:NumberOfNodes
    edgeSet = NL_G_EdgesOfNode(TopologyGraph,i);
    edgeCount = length(edgeSet);
    disp("Node "+string(i)+" has "+string(edgeCount)+" edges");
    
    if edgeCount > maxEdges then
        maxEdges = edgeCount;
        maxNode = i;
    end
end

disp("Node with maximum edges = "+string(maxNode));
disp("Maximum edges = "+string(maxEdges));
