From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-eventhub: 5.15.0 -> 36.0.0
Date: Sat, 03 May 2025 09:50:39 +0000
Message-ID: <403856.patch.14210fd0cda1@nixpkgs.nixlore.dev>
In-Reply-To: <403856@nixpkgs.nixlore.dev>
References: <403856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403856/commits/14210fd0cda1e9839678945db3b3e2a4f9ffd61d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/azure-eventhub/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/azure-eventhub/default.nix b/pkgs/development/python-modules/azure-eventhub/default.nix
index 5f4c8615ddf8..a400e2a5bcb3 100644
--- a/pkgs/development/python-modules/azure-eventhub/default.nix
+++ b/pkgs/development/python-modules/azure-eventhub/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "azure-eventhub";
-  version = "5.15.0";
+  version = "36.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "azure-sdk-for-python";
-    tag = "azure-eventhub_${version}";
-    hash = "sha256-zpj1DUeFCXgVw44LcBCYtuFcQtA9BnrDKAxKSYzu4ts=";
+    tag = "azure-mgmt-containerservice_${version}";
+    hash = "sha256-MnutSwx4mNDR9ofIRkAx6qJy0UH18+F9BY5oOn46tR0=";
   };
 
   sourceRoot = "${src.name}/sdk/eventhub/azure-eventhub";
