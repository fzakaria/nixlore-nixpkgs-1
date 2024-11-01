From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpauth: 2.3.7 -> 2.3.8
Date: Fri, 01 Nov 2024 02:51:07 +0000
Message-ID: <352772.patch.7581a1c1848b@nixpkgs.nixlore.dev>
In-Reply-To: <352772@nixpkgs.nixlore.dev>
References: <352772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352772/commits/7581a1c1848b72bb3eb48f561dd7fcc6e3d2457c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpauth/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gp/gpauth/package.nix b/pkgs/by-name/gp/gpauth/package.nix
index c54be41b2f06..cfa6e0deb99f 100644
--- a/pkgs/by-name/gp/gpauth/package.nix
+++ b/pkgs/by-name/gp/gpauth/package.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "gpauth";
-  version = "2.3.7";
+  version = "2.3.8";
 
   src = fetchFromGitHub {
     owner = "yuezk";
     repo = "GlobalProtect-openconnect";
     rev = "v${version}";
-    hash = "sha256-Zr888II65bUjrbStZfD0AYCXKY6VdKVJHQhbKwaY3is=";
+    hash = "sha256-ZIAY0Dkv6uukCfh9e2D6h5ZxVdZX/04laV09mmu5Fm0=";
   };
 
   buildAndTestSubdir = "apps/gpauth";
-  cargoHash = "sha256-AuYw8CC0bMJzIJJQXhcQajQ4SACz4aKv6rG4HMq7U18=";
+  cargoHash = "sha256-mk6vIIinSppmiJXYlt7uCxjpKq1YpYtKhu3t8saJd/k=";
 
   nativeBuildInputs = [
     perl
