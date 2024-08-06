From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] azure-cli-extensions.vmware: 6.0.1 -> 7.0.0
Date: Tue, 06 Aug 2024 07:04:43 +0000
Message-ID: <332650.patch.3761217491dc@nixpkgs.nixlore.dev>
In-Reply-To: <332650@nixpkgs.nixlore.dev>
References: <332650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332650/commits/3761217491dc7cd582b1df00ece06f64f5a598c2
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/az/azure-cli/extensions-generated.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.nix b/pkgs/by-name/az/azure-cli/extensions-generated.nix
index 93dbd2bb776e..0ae0152ab66a 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.nix
@@ -1025,9 +1025,9 @@
   };
   vmware = mkAzExtension rec {
     pname = "vmware";
-    version = "6.0.1";
+    version = "7.0.0";
     url = "https://azcliprod.blob.core.windows.net/cli-extensions/vmware-${version}-py2.py3-none-any.whl";
-    sha256 = "2e07a4ddf1b244cfe8b63a29b7f82c3ec94294f10bacfe8fd604841d290020b5";
+    sha256 = "e0fadce4fc02996443a8e1673d19ebd24383c584ca89bd396ce963e85865ac0d";
     description = "Azure VMware Solution commands";
   };
   webapp = mkAzExtension rec {
