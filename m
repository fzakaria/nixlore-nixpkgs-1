From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/36] azure-cli-extensions.astronomer: init at 1.0.0
Date: Fri, 26 Apr 2024 14:50:04 +0000
Message-ID: <306999.patch.0301d0487d95@nixpkgs.nixlore.dev>
In-Reply-To: <306999@nixpkgs.nixlore.dev>
References: <306999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306999/commits/0301d0487d9550be7be449c9fc27ac8f59da9361
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/tools/admin/azure-cli/extensions-generated.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/admin/azure-cli/extensions-generated.nix b/pkgs/tools/admin/azure-cli/extensions-generated.nix
index 8e872e7bba25..78183ddaa150 100644
--- a/pkgs/tools/admin/azure-cli/extensions-generated.nix
+++ b/pkgs/tools/admin/azure-cli/extensions-generated.nix
@@ -111,6 +111,13 @@
     sha256 = "9107762296c67ef4035256a9790b075040f263804116a3f9a6866227ff6019ed";
     description = "Microsoft Azure Command-Line Tools App Service on Kubernetes Extension";
   };
+  astronomer = mkAzExtension rec {
+    pname = "astronomer";
+    version = "1.0.0";
+    url = "https://azcliprod.blob.core.windows.net/cli-extensions/astronomer-${version}-py3-none-any.whl";
+    sha256 = "b4ca41b5d9cb77aed2b462ded4a392ae3ce896ce8d9cb94a08671d0cb68176cd";
+    description = "Microsoft Azure Command-Line Tools Astronomer Extension";
+  };
   authV2 = mkAzExtension rec {
     pname = "authV2";
     version = "0.1.3";
