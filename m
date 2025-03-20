From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/8]_gd:_re=E2=80=90enable_tests?=
Date: Thu, 20 Mar 2025 09:38:29 +0000
Message-ID: <391525.patch.fd0a910fd31b@nixpkgs.nixlore.dev>
In-Reply-To: <391525@nixpkgs.nixlore.dev>
References: <391525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391525/commits/fd0a910fd31b18d7d39c3b06c0a8ef78b8db7f3d
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gd/gd/package.nix b/pkgs/by-name/gd/gd/package.nix
index e74e3f7cedfe..98d55df7f535 100644
--- a/pkgs/by-name/gd/gd/package.nix
+++ b/pkgs/by-name/gd/gd/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  doCheck = false; # fails 2 tests
+  doCheck = true;
 
   meta = {
     homepage = "https://libgd.github.io/";
