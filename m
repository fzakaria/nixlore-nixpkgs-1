From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] azure-cli-extensions.scvmm: 1.0.0 -> 1.1.1
Date: Tue, 06 Aug 2024 07:04:41 +0000
Message-ID: <332650.patch.7c2afac7ad83@nixpkgs.nixlore.dev>
In-Reply-To: <332650@nixpkgs.nixlore.dev>
References: <332650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332650/commits/7c2afac7ad8383d29368eeae70445054eb5672d1
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/az/azure-cli/extensions-generated.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.nix b/pkgs/by-name/az/azure-cli/extensions-generated.nix
index d22299d1d024..0a1615013548 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.nix
@@ -864,9 +864,9 @@
   };
   scvmm = mkAzExtension rec {
     pname = "scvmm";
-    version = "1.0.0";
+    version = "1.1.1";
     url = "https://azcliprod.blob.core.windows.net/cli-extensions/scvmm-${version}-py2.py3-none-any.whl";
-    sha256 = "565aa9d75dd4d276df2f8ffec5311bd2ae16a2d6172d525a7763fc5972b262b7";
+    sha256 = "7d704578bc5eb60b8105de0b4a924176581a4cf2fd162b0896d81246f7f73a68";
     description = "Microsoft Azure Command-Line Tools SCVMM Extension";
   };
   self-help = mkAzExtension rec {
