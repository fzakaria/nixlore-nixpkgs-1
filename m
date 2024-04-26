From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/36] azure-cli-extensions.mdp: init at 1.0.0b1
Date: Fri, 26 Apr 2024 14:50:10 +0000
Message-ID: <306999.patch.1308d3dbb9e1@nixpkgs.nixlore.dev>
In-Reply-To: <306999@nixpkgs.nixlore.dev>
References: <306999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306999/commits/1308d3dbb9e108e403f70b29bc1af6c2a4deb629
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/tools/admin/azure-cli/extensions-generated.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/admin/azure-cli/extensions-generated.nix b/pkgs/tools/admin/azure-cli/extensions-generated.nix
index 32c48cfa51f0..5829f897a973 100644
--- a/pkgs/tools/admin/azure-cli/extensions-generated.nix
+++ b/pkgs/tools/admin/azure-cli/extensions-generated.nix
@@ -650,6 +650,13 @@
     sha256 = "22ddf4b1cdc77e99262cb6089c4d96040065828a1d38a2709fdb945d3c851839";
     description = "Support for Management Partner preview";
   };
+  mdp = mkAzExtension rec {
+    pname = "mdp";
+    version = "1.0.0b1";
+    url = "https://azcliprod.blob.core.windows.net/cli-extensions/mdp-${version}-py3-none-any.whl";
+    sha256 = "7875607d84eaf835afe73b9eee9280a5169c5b0b1dd1b66a6eff593fe292a4de";
+    description = "Microsoft Azure Command-Line Tools Mdp Extension";
+  };
   mixed-reality = mkAzExtension rec {
     pname = "mixed-reality";
     version = "0.0.5";
