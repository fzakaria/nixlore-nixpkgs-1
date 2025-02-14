From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] garnet: 1.0.54 -> 1.0.55
Date: Fri, 14 Feb 2025 19:30:56 +0000
Message-ID: <382123.patch.187a7451e637@nixpkgs.nixlore.dev>
In-Reply-To: <382123@nixpkgs.nixlore.dev>
References: <382123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382123/commits/187a7451e637b5d77c54cd2e449cc481176a4ada
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoft/garnet/compare/v1.0.54...v1.0.55

Changelog: https://github.com/microsoft/garnet/releases/tag/v1.0.55
(cherry picked from commit cc5ad5c14933208b1d0ed8800c1b55f07c14186e)
---
 pkgs/by-name/ga/garnet/deps.json   | 5 -----
 pkgs/by-name/ga/garnet/package.nix | 4 ++--
 2 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ga/garnet/deps.json b/pkgs/by-name/ga/garnet/deps.json
index 56c17f432cc2..46004d44a882 100644
--- a/pkgs/by-name/ga/garnet/deps.json
+++ b/pkgs/by-name/ga/garnet/deps.json
@@ -144,11 +144,6 @@
     "version": "8.0.0",
     "hash": "sha256-hNTkpKdCLY5kIuOmznD1mY+pRdJ0PKu2HypyXog9vb0="
   },
-  {
-    "pname": "NLua",
-    "version": "1.7.3",
-    "hash": "sha256-2+eOxal0BDwAc6nJTNsFvf5E0KdfksIie7C7hEKeQos="
-  },
   {
     "pname": "System.ClientModel",
     "version": "1.0.0",
diff --git a/pkgs/by-name/ga/garnet/package.nix b/pkgs/by-name/ga/garnet/package.nix
index 740b45574e61..30ded66f519e 100644
--- a/pkgs/by-name/ga/garnet/package.nix
+++ b/pkgs/by-name/ga/garnet/package.nix
@@ -8,13 +8,13 @@
 
 buildDotnetModule rec {
   pname = "garnet";
-  version = "1.0.54";
+  version = "1.0.55";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "garnet";
     tag = "v${version}";
-    hash = "sha256-tTJz4LilzrSDDmsTwRRK3Svif3ewUWuU3nbUN8GyyPY=";
+    hash = "sha256-yeaSSQXsTw6JsF2ugCRSIWCSwuOYuWLErb77/CBraQE=";
   };
 
   projectFile = "main/GarnetServer/GarnetServer.csproj";
