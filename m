From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.azure-kusto-data: 4.6.3 -> 5.0.2
Date: Mon, 21 Apr 2025 14:47:08 +0000
Message-ID: <400541.patch.aaf1b0662e5b@nixpkgs.nixlore.dev>
In-Reply-To: <400541@nixpkgs.nixlore.dev>
References: <400541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400541/commits/aaf1b0662e5bbd80a982d3bec18c724f7ecd6bae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/azure-kusto-data/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-kusto-data/default.nix b/pkgs/development/python-modules/azure-kusto-data/default.nix
index d504b01fc559..83ccc26887c2 100644
--- a/pkgs/development/python-modules/azure-kusto-data/default.nix
+++ b/pkgs/development/python-modules/azure-kusto-data/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "azure-kusto-data";
-  version = "4.6.3";
+  version = "5.0.2";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "Azure";
     repo = "azure-kusto-python";
     tag = "v${version}";
-    hash = "sha256-VndOEvSi4OMf/yAjNl34X9IFF0T+wNfjlPW8NfdrwUo=";
+    hash = "sha256-ILpY9AQ9A+31c9uBiyLLUzRKccm8Kt3b/ZXk1gIZZA8=";
   };
 
   sourceRoot = "${src.name}/${pname}";
