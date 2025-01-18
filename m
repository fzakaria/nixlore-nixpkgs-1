From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cargo-make: 0.37.23 -> 0.37.24
Date: Sat, 18 Jan 2025 16:43:38 +0000
Message-ID: <374845.patch.c3885f581b47@nixpkgs.nixlore.dev>
In-Reply-To: <374845@nixpkgs.nixlore.dev>
References: <374845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374845/commits/c3885f581b47e3058e472376c8411110953a3ca6
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sagiegurari/cargo-make/compare/0.37.23...0.37.24

Changelog: https://github.com/sagiegurari/cargo-make/blob/0.37.24/CHANGELOG.md?plain=1#L3-L9

This patch has been generated with following command

```bash
nix-shell ./maintainers/scripts/update.nix --argstr package cargo-make
```
---
 pkgs/by-name/ca/cargo-make/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-make/package.nix b/pkgs/by-name/ca/cargo-make/package.nix
index cb4afb6cfecd..e401f4040e28 100644
--- a/pkgs/by-name/ca/cargo-make/package.nix
+++ b/pkgs/by-name/ca/cargo-make/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-make";
-  version = "0.37.23";
+  version = "0.37.24";
 
   src = fetchFromGitHub {
     owner = "sagiegurari";
     repo = "cargo-make";
     rev = version;
-    hash = "sha256-yYZasrnfxpLf0z6GndLYhkIFfVNjTkx4zdfHYX6WyXk=";
+    hash = "sha256-hrUd4J15cDyd78BVVzi8jiDqJI1dE35WUdOo6Tq8gH8=";
   };
 
-  cargoHash = "sha256-X4FhUqhf58wbl3A8nlXAqnYkkaXajxxqRyJn5K7BVqM=";
+  cargoHash = "sha256-kSoEqiaKeS0VYk7MTir6twY/gXJWjEbS+nFlC3CH8HU=";
 
   nativeBuildInputs = [
     pkg-config
