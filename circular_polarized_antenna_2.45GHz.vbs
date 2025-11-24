Dim oAnsoftApp
Dim oDesktop
Dim oProject
Dim oDesign
Dim oEditor
Dim oModule

Set oAnsoftApp = CreateObject("AnsoftHfss.HfssScriptInterface")
Set oDesktop = oAnsoftApp.GetAppDesktop()
oDesktop.RestoreWindow

Set oProject = oDesktop.NewProject
Set oDesign = oProject.InsertDesign("HFSS", "Circular_Polarized_Patch_2.45GHz", "DrivenModal", "")
Set oEditor = oDesign.SetActiveEditor("3D Modeler")

oEditor.SetModelUnits Array("NAME:Units Parameter", "Units:=", "mm", "Rescale:=", false)

Dim freq
freq = 2.45

Dim substrate_width
Dim substrate_length
Dim substrate_height
Dim patch_length
Dim patch_thickness
Dim corner_cut
Dim feed_x
Dim feed_y
Dim feed_radius
Dim ground_thickness
Dim airbox_width
Dim airbox_length
Dim airbox_height

substrate_width = 80
substrate_length = 80
substrate_height = 1.6
patch_length = 28.8
patch_thickness = 0.035
corner_cut = 7.2
feed_x = -6
feed_y = 0
feed_radius = 0.65
ground_thickness = 0.035
airbox_width = 200
airbox_length = 200
airbox_height = 150

oEditor.CreateBox Array("NAME:BoxParameters", "XPosition:=", -substrate_length/2 & "mm", "YPosition:=", -substrate_width/2 & "mm", "ZPosition:=", "0mm", "XSize:=", substrate_length & "mm", "YSize:=", substrate_width & "mm", "ZSize:=", substrate_height & "mm"), Array("NAME:Attributes", "Name:=", "Substrate", "Flags:=", "", "Color:=", "(143 175 143)", "Transparency:=", 0.8, "PartCoordinateSystem:=", "Global", "UDMId:=", "", "MaterialValue:=", Chr(34) & "vacuum" & Chr(34), "SurfaceMaterialValue:=", Chr(34) & Chr(34), "SolveInside:=", true, "IsMaterialEditable:=", true, "UseMaterialAppearance:=", false, "IsLightweight:=", false)

oEditor.CreateBox Array("NAME:BoxParameters", "XPosition:=", -substrate_length/2 & "mm", "YPosition:=", -substrate_width/2 & "mm", "ZPosition:=", -ground_thickness & "mm", "XSize:=", substrate_length & "mm", "YSize:=", substrate_width & "mm", "ZSize:=", ground_thickness & "mm"), Array("NAME:Attributes", "Name:=", "Ground", "Flags:=", "", "Color:=", "(255 128 65)", "Transparency:=", 0, "PartCoordinateSystem:=", "Global", "UDMId:=", "", "MaterialValue:=", Chr(34) & "pec" & Chr(34), "SurfaceMaterialValue:=", Chr(34) & Chr(34), "SolveInside:=", false, "IsMaterialEditable:=", true, "UseMaterialAppearance:=", false, "IsLightweight:=", false)

oEditor.CreateBox Array("NAME:BoxParameters", "XPosition:=", -patch_length/2 & "mm", "YPosition:=", -patch_length/2 & "mm", "ZPosition:=", substrate_height & "mm", "XSize:=", patch_length & "mm", "YSize:=", patch_length & "mm", "ZSize:=", patch_thickness & "mm"), Array("NAME:Attributes", "Name:=", "Patch", "Flags:=", "", "Color:=", "(255 128 65)", "Transparency:=", 0, "PartCoordinateSystem:=", "Global", "UDMId:=", "", "MaterialValue:=", Chr(34) & "pec" & Chr(34), "SurfaceMaterialValue:=", Chr(34) & Chr(34), "SolveInside:=", false, "IsMaterialEditable:=", true, "UseMaterialAppearance:=", false, "IsLightweight:=", false)

oEditor.CreateBox Array("NAME:BoxParameters", "XPosition:=", patch_length/2 - corner_cut & "mm", "YPosition:=", patch_length/2 - corner_cut & "mm", "ZPosition:=", substrate_height & "mm", "XSize:=", corner_cut & "mm", "YSize:=", corner_cut & "mm", "ZSize:=", patch_thickness & "mm"), Array("NAME:Attributes", "Name:=", "Corner_Cut", "Flags:=", "", "Color:=", "(132 132 193)", "Transparency:=", 0, "PartCoordinateSystem:=", "Global", "UDMId:=", "", "MaterialValue:=", Chr(34) & "vacuum" & Chr(34), "SurfaceMaterialValue:=", Chr(34) & Chr(34), "SolveInside:=", true, "IsMaterialEditable:=", true, "UseMaterialAppearance:=", false, "IsLightweight:=", false)

oEditor.Subtract Array("NAME:Selections", "Blank Parts:=", "Patch", "Tool Parts:=", "Corner_Cut"), Array("NAME:SubtractParameters", "KeepOriginals:=", false)

oEditor.CreateCylinder Array("NAME:CylinderParameters", "XCenter:=", feed_x & "mm", "YCenter:=", feed_y & "mm", "ZCenter:=", -ground_thickness & "mm", "Radius:=", feed_radius & "mm", "Height:=", substrate_height & "mm", "WhichAxis:=", "Z", "NumSides:=", "0"), Array("NAME:Attributes", "Name:=", "Feed_Pin", "Flags:=", "", "Color:=", "(255 128 65)", "Transparency:=", 0, "PartCoordinateSystem:=", "Global", "UDMId:=", "", "MaterialValue:=", Chr(34) & "pec" & Chr(34), "SurfaceMaterialValue:=", Chr(34) & Chr(34), "SolveInside:=", false, "IsMaterialEditable:=", true, "UseMaterialAppearance:=", false, "IsLightweight:=", false)

oEditor.CreateBox Array("NAME:BoxParameters", "XPosition:=", -airbox_length/2 & "mm", "YPosition:=", -airbox_width/2 & "mm", "ZPosition:=", -airbox_height/4 & "mm", "XSize:=", airbox_length & "mm", "YSize:=", airbox_width & "mm", "ZSize:=", airbox_height & "mm"), Array("NAME:Attributes", "Name:=", "AirBox", "Flags:=", "Wireframe", "Color:=", "(143 175 143)", "Transparency:=", 0.9, "PartCoordinateSystem:=", "Global", "UDMId:=", "", "MaterialValue:=", Chr(34) & "vacuum" & Chr(34), "SurfaceMaterialValue:=", Chr(34) & Chr(34), "SolveInside:=", true, "IsMaterialEditable:=", true, "UseMaterialAppearance:=", false, "IsLightweight:=", false)

Set oModule = oDesign.GetModule("BoundarySetup")

oModule.AssignRadiation Array("NAME:Rad1", "Faces:=", Array(oEditor.GetFaceIDs("AirBox")), "IsFssReference:=", false, "IsForPML:=", false)

oEditor.CreateRectangle Array("NAME:RectangleParameters", "XStart:=", feed_x - 2*feed_radius & "mm", "YStart:=", feed_y - 2*feed_radius & "mm", "ZStart:=", "0mm", "Width:=", 4*feed_radius & "mm", "Height:=", substrate_height & "mm", "WhichAxis:=", "Y"), Array("NAME:Attributes", "Name:=", "Port_Sheet", "Flags:=", "", "Color:=", "(128 0 128)", "Transparency:=", 0.75, "PartCoordinateSystem:=", "Global", "UDMId:=", "", "MaterialValue:=", Chr(34) & "vacuum" & Chr(34), "SurfaceMaterialValue:=", Chr(34) & Chr(34), "SolveInside:=", true, "IsMaterialEditable:=", true, "UseMaterialAppearance:=", false, "IsLightweight:=", false)

oModule.AssignLumpedPort Array("NAME:Port1", "Faces:=", Array(oEditor.GetFaceIDs("Port_Sheet")), "DoDeembed:=", false, Array("NAME:Modes", Array("NAME:Mode1", "ModeNum:=", 1, "UseIntLine:=", true, Array("NAME:IntLine", "Start:=", Array(feed_x & "mm", feed_y & "mm", "0mm"), "End:=", Array(feed_x & "mm", feed_y & "mm", substrate_height & "mm")), "CharImp:=", "Zpi", "AlignmentGroup:=", 0, "RenormImp:=", "50ohm")), "ShowReporterFilter:=", false, "ReporterFilter:=", Array(true), "Impedance:=", "50ohm")

Set oModule = oDesign.GetModule("AnalysisSetup")

oModule.InsertSetup "HfssDrivenModal", Array("NAME:Setup1", "Frequency:=", freq & "GHz", "MaxDeltaS:=", 0.01, "PortsOnly:=", false, "UseMatrixConv:=", false, "MaximumPasses:=", 20, "MinimumPasses:=", 1, "MinimumConvergedPasses:=", 1, "PercentRefinement:=", 30, "IsEnabled:=", true, "BasisOrder:=", 1, "DoLambdaRefine:=", true, "DoMaterialLambda:=", true, "SetLambdaTarget:=", false, "Target:=", 0.3333, "UseMaxTetIncrease:=", false, "PortAccuracy:=", 2, "UseABCOnPort:=", false, "SetPortMinMaxTri:=", false, "UseDomains:=", false, "UseIterativeSolver:=", false, "SaveRadFieldsOnly:=", false, "SaveAnyFields:=", true, "IESolverType:=", "Auto", "LambdaTargetForIESolver:=", 0.15, "UseDefaultLambdaTgtForIESolver:=", true)

oModule.InsertFrequencySweep "Setup1", Array("NAME:Sweep1", "IsEnabled:=", true, "RangeType:=", "LinearCount", "RangeStart:=", "2.3GHz", "RangeEnd:=", "2.6GHz", "RangeCount:=", 61, "Type:=", "Discrete", "SaveFields:=", false, "SaveRadFields:=", false, "InterpTolerance:=", 0.5, "InterpMaxSolns:=", 250, "InterpMinSolns:=", 0, "InterpMinSubranges:=", 1, "ExtrapToDC:=", false, "InterpUseS:=", true, "InterpUsePortImped:=", false, "InterpUsePropConst:=", true, "UseDerivativeConvergence:=", false, "InterpDerivTolerance:=", 0.2, "UseFullBasis:=", true, "EnforcePassivity:=", true, "PassivityErrorTolerance:=", 0.0001)

Set oModule = oDesign.GetModule("ModelSetup")

oModule.AddMaterial Array("NAME:FR4", Array("NAME:AttachedData"), Array("NAME:ModifierData"), "permittivity:=", "4.4", "conductivity:=", "0", "dielectric_loss_tangent:=", "0.02", "permeability:=", "1")

oEditor.ChangeProperty Array("NAME:AllTabs", Array("NAME:Geometry3DAttributeTab", Array("NAME:PropServers", "Substrate"), Array("NAME:ChangedProps", Array("NAME:Material", "Value:=", Chr(34) & "FR4" & Chr(34)))))

oDesign.Undo
oDesign.Undo

oModule.AddMaterial Array("NAME:FR4_epoxy", Array("NAME:AttachedData"), Array("NAME:ModifierData"), "permittivity:=", "4.4", "conductivity:=", "0", "dielectric_loss_tangent:=", "0.02", "magnetic_loss_tangent:=", "0", "permeability:=", "1")

oEditor.ChangeProperty Array("NAME:AllTabs", Array("NAME:Geometry3DAttributeTab", Array("NAME:PropServers", "Substrate"), Array("NAME:ChangedProps", Array("NAME:Material", "Value:=", Chr(34) & "FR4_epoxy" & Chr(34)))))

oProject.Save

MsgBox "Circular Polarized Patch Antenna design completed successfully at " & freq & " GHz"
