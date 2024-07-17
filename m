From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] azure-cli-extension.informatica: init at 1.0.0b1
Date: Wed, 17 Jul 2024 16:15:12 +0000
Message-ID: <327959.patch.34aa63240a83@nixpkgs.nixlore.dev>
In-Reply-To: <327959@nixpkgs.nixlore.dev>
References: <327959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327959/commits/34aa63240a83739606c7dcc4a0e1a1ec46f3722a
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/az/azure-cli/extensions-generated.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.nix b/pkgs/by-name/az/azure-cli/extensions-generated.nix
index 6555d9f641a3..e77b6ad903e4 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.nix
@@ -561,6 +561,13 @@
     sha256 = "0680948362e12138c9582e68e471533482749bd660bfe3c8c2a4d856e90927b0";
     description = "Microsoft Azure Command-Line Tools StorageImportExport Extension";
   };
+  informatica = mkAzExtension rec {
+    pname = "informatica";
+    version = "1.0.0b1";
+    url = "https://azcliprod.blob.core.windows.net/cli-extensions/informatica-${version}-py3-none-any.whl";
+    sha256 = "6166ae91c78e74c01af3bd1ead2d62832707e176ea0f7d5d30a5dd485f482462";
+    description = "Microsoft Azure Command-Line Tools Informatica Extension";
+  };
   init = mkAzExtension rec {
     pname = "init";
     version = "0.1.0";
