From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua51Packages.libluv: 1.50.0-1 -> 1.51.0-1
Date: Wed, 21 May 2025 09:11:58 +0000
Message-ID: <409343.patch.33c12af90d50@nixpkgs.nixlore.dev>
In-Reply-To: <409343@nixpkgs.nixlore.dev>
References: <409343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409343/commits/33c12af90d507f5a536d21a219faa8098bebd2e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/luv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lua-modules/luv/default.nix b/pkgs/development/lua-modules/luv/default.nix
index 61de3da4c359..509b7d2c2397 100644
--- a/pkgs/development/lua-modules/luv/default.nix
+++ b/pkgs/development/lua-modules/luv/default.nix
@@ -12,7 +12,7 @@
 
 buildLuarocksPackage rec {
   pname = "luv";
-  version = "1.50.0-1";
+  version = "1.51.0-1";
 
   src = fetchFromGitHub {
     owner = "luvit";
@@ -20,7 +20,7 @@ buildLuarocksPackage rec {
     rev = version;
     # Need deps/lua-compat-5.3 only
     fetchSubmodules = true;
-    hash = "sha256-PS3+qpELpX0tr7UqrlnE4NYScJb50j+9J4fbH9CTr/s=";
+    hash = "sha256-vQfr0TwhkvRDJwZnxDD/53yCzyDouzQimTnwj4drs/c=";
   };
 
   # to make sure we dont use bundled deps
