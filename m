From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/37] azure-cli-extensions.networkcloud: 2.0.0b2 -> 2.0.0b4
Date: Tue, 08 Oct 2024 06:54:51 +0000
Message-ID: <347241.patch.670c535a2d84@nixpkgs.nixlore.dev>
In-Reply-To: <347241@nixpkgs.nixlore.dev>
References: <347241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347241/commits/670c535a2d84d3472665b3fd8dc35fe00a6dcd96
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/az/azure-cli/extensions-generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.nix b/pkgs/by-name/az/azure-cli/extensions-generated.nix
index 564b400ddde5..76f0330021af 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.nix
@@ -731,10 +731,10 @@
   };
   networkcloud = mkAzExtension rec {
     pname = "networkcloud";
-    version = "2.0.0b2";
+    version = "2.0.0b4";
     url = "https://azcliprod.blob.core.windows.net/cli-extensions/networkcloud-${version}-py3-none-any.whl";
-    sha256 = "28c43560516e254ab60708c0ac8cf868795ce76e4aa9da1548584b22331af467";
-    description = "Support for Azure Operator Nexus network cloud commands based on 2023-10-01-preview API version";
+    sha256 = "06707a008405739a5639230f3fd094031084a69f867648503aed4039d118ad9f";
+    description = "Support for Azure Operator Nexus network cloud commands based on 2024-07-01 API version";
   };
   new-relic = mkAzExtension rec {
     pname = "new-relic";
