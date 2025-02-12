From: "Giovanni Bassi" <giggio@giggio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli-extensions.containerapp: add new dependency
Date: Wed, 12 Feb 2025 05:20:02 +0000
Message-ID: <381361.patch.e6f863a1888b@nixpkgs.nixlore.dev>
In-Reply-To: <381361@nixpkgs.nixlore.dev>
References: <381361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381361/commits/e6f863a1888bcdf7211ae274ee5037adc89285fa
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was added upstream, build was failing.
---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index 17bc2d60f3b4..4841d16f2cab 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -90,6 +90,7 @@
     propagatedBuildInputs = with python3Packages; [
       docker
       pycomposefile
+      kubernetes
     ];
     meta.maintainers = with lib.maintainers; [ giggio ];
   };
