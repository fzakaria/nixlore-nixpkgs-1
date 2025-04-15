From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud-hypervisor: add riscv64-linux to meta.platforms
Date: Tue, 15 Apr 2025 07:37:23 +0000
Message-ID: <398789.patch.e157ddc9364d@nixpkgs.nixlore.dev>
In-Reply-To: <398789@nixpkgs.nixlore.dev>
References: <398789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398789/commits/e157ddc9364dc8623601391bba6508fb8d60778c
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supported since v45.0.  Tested build by cross compiling.
---
 pkgs/by-name/cl/cloud-hypervisor/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cl/cloud-hypervisor/package.nix b/pkgs/by-name/cl/cloud-hypervisor/package.nix
index bfaf3e536471..442a83cf3e26 100644
--- a/pkgs/by-name/cl/cloud-hypervisor/package.nix
+++ b/pkgs/by-name/cl/cloud-hypervisor/package.nix
@@ -57,6 +57,7 @@ rustPlatform.buildRustPackage rec {
     ];
     platforms = [
       "aarch64-linux"
+      "riscv64-linux"
       "x86_64-linux"
     ];
   };
