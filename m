From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/37] azure-cli-extensions.peering: 0.2.1 -> 1.0.0
Date: Tue, 08 Oct 2024 06:54:53 +0000
Message-ID: <347241.patch.b2d25a15a41b@nixpkgs.nixlore.dev>
In-Reply-To: <347241@nixpkgs.nixlore.dev>
References: <347241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347241/commits/b2d25a15a41b29c0e0a52c9a7e7c67497284028b
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/az/azure-cli/extensions-generated.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.nix b/pkgs/by-name/az/azure-cli/extensions-generated.nix
index 37353311c580..2dd1fdddda53 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.nix
@@ -801,9 +801,9 @@
   };
   peering = mkAzExtension rec {
     pname = "peering";
-    version = "0.2.1";
+    version = "1.0.0";
     url = "https://azcliprod.blob.core.windows.net/cli-extensions/peering-${version}-py3-none-any.whl";
-    sha256 = "b068c12b47f17304af51431a2ae975339b7d4601a180e83916efae73d7c42600";
+    sha256 = "fe4e3ba85c1f65966a059291e46ebeb7c956f28da2b15b541b0492765b623992";
     description = "Microsoft Azure Command-Line Tools PeeringManagementClient Extension";
   };
   portal = mkAzExtension rec {
