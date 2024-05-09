From: "admercs" <adam.michael.erickson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/79] update
Date: Thu, 09 May 2024 22:30:42 +0000
Message-ID: <310445.patch.7e445334801d@nixpkgs.nixlore.dev>
In-Reply-To: <310445@nixpkgs.nixlore.dev>
References: <310445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310445/commits/7e445334801d583d9b8c161eee7ae968f63a3a8e
X-GitHub-Login: admercs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 Botnix.sln | 46 ++++++++++++++++++++++++++++++++++++++++++++++
 README.md  |  5 +++--
 2 files changed, 49 insertions(+), 2 deletions(-)
 create mode 100644 Botnix.sln

diff --git a/Botnix.sln b/Botnix.sln
new file mode 100644
index 000000000000..7e85dfc4681d
--- /dev/null
+++ b/Botnix.sln
@@ -0,0 +1,46 @@
+﻿
+Microsoft Visual Studio Solution File, Format Version 12.00
+# Visual Studio Version 17
+VisualStudioVersion = 17.5.002.0
+MinimumVisualStudioVersion = 10.0.40219.1
+Project("{2150E333-8FDC-42A3-9474-1A3956D46DE8}") = "pkgs", "pkgs", "{5409EC02-F605-4206-BA35-E5E783FF9775}"
+EndProject
+Project("{2150E333-8FDC-42A3-9474-1A3956D46DE8}") = "test", "test", "{73A99F38-4CC2-4FDB-82F9-AF8B4207786A}"
+EndProject
+Project("{2150E333-8FDC-42A3-9474-1A3956D46DE8}") = "dotnet", "dotnet", "{A95D24EF-9546-4B84-9859-467D7AD175B2}"
+EndProject
+Project("{2150E333-8FDC-42A3-9474-1A3956D46DE8}") = "project-references", "project-references", "{AAE750D6-77FD-4A76-A5FB-FB8A382488B0}"
+EndProject
+Project("{9A19103F-16F7-4668-BE54-9A1E7A4F7556}") = "Application", "pkgs\test\dotnet\project-references\application\Application.csproj", "{708527A6-9A19-4BE5-898B-A343719AF9BE}"
+EndProject
+Project("{9A19103F-16F7-4668-BE54-9A1E7A4F7556}") = "Library", "pkgs\test\dotnet\project-references\library\Library.csproj", "{88C21A8E-95F3-43F9-94CE-7F260E3E33DE}"
+EndProject
+Global
+	GlobalSection(SolutionConfigurationPlatforms) = preSolution
+		Debug|Any CPU = Debug|Any CPU
+		Release|Any CPU = Release|Any CPU
+	EndGlobalSection
+	GlobalSection(ProjectConfigurationPlatforms) = postSolution
+		{708527A6-9A19-4BE5-898B-A343719AF9BE}.Debug|Any CPU.ActiveCfg = Debug|Any CPU
+		{708527A6-9A19-4BE5-898B-A343719AF9BE}.Debug|Any CPU.Build.0 = Debug|Any CPU
+		{708527A6-9A19-4BE5-898B-A343719AF9BE}.Release|Any CPU.ActiveCfg = Release|Any CPU
+		{708527A6-9A19-4BE5-898B-A343719AF9BE}.Release|Any CPU.Build.0 = Release|Any CPU
+		{88C21A8E-95F3-43F9-94CE-7F260E3E33DE}.Debug|Any CPU.ActiveCfg = Debug|Any CPU
+		{88C21A8E-95F3-43F9-94CE-7F260E3E33DE}.Debug|Any CPU.Build.0 = Debug|Any CPU
+		{88C21A8E-95F3-43F9-94CE-7F260E3E33DE}.Release|Any CPU.ActiveCfg = Release|Any CPU
+		{88C21A8E-95F3-43F9-94CE-7F260E3E33DE}.Release|Any CPU.Build.0 = Release|Any CPU
+	EndGlobalSection
+	GlobalSection(SolutionProperties) = preSolution
+		HideSolutionNode = FALSE
+	EndGlobalSection
+	GlobalSection(NestedProjects) = preSolution
+		{73A99F38-4CC2-4FDB-82F9-AF8B4207786A} = {5409EC02-F605-4206-BA35-E5E783FF9775}
+		{A95D24EF-9546-4B84-9859-467D7AD175B2} = {73A99F38-4CC2-4FDB-82F9-AF8B4207786A}
+		{AAE750D6-77FD-4A76-A5FB-FB8A382488B0} = {A95D24EF-9546-4B84-9859-467D7AD175B2}
+		{708527A6-9A19-4BE5-898B-A343719AF9BE} = {AAE750D6-77FD-4A76-A5FB-FB8A382488B0}
+		{88C21A8E-95F3-43F9-94CE-7F260E3E33DE} = {AAE750D6-77FD-4A76-A5FB-FB8A382488B0}
+	EndGlobalSection
+	GlobalSection(ExtensibilityGlobals) = postSolution
+		SolutionGuid = {FE60C3BE-48C8-410B-BDFA-E3C719C4DFE0}
+	EndGlobalSection
+EndGlobal
diff --git a/README.md b/README.md
index 59c40f403d06..8546cd4c1b51 100644
--- a/README.md
+++ b/README.md
@@ -29,14 +29,15 @@
 
 ## Operational Modes
 
-The Botnix OS will be available in three different variants:
+The Botnix OS will be available in five different variants:
 
 * Agent
 * Orchestrator
+* Monitor
 * Simulator (via [AutonomySim](https://github.com/nervosys/AutonomySim))
 * Developer
 
-At present, we are focusing on the `Agent Mode`. Each of the modes reflects different use cases within the realm of autonomous systems.
+At present, we are focusing on the `Agent` mode. Each of the modes reflects different use cases within the realm of autonomous systems.
 
 ## Getting Started
 
