From: "Purin" <118902463+Dylouwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modrinth-app: 0.9.0 -> 0.9.3 (#395691)
Date: Thu, 03 Apr 2025 17:14:15 +0000
Message-ID: <395796.patch.ab9251607499@nixpkgs.nixlore.dev>
In-Reply-To: <395796@nixpkgs.nixlore.dev>
References: <395796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395796/commits/ab925160749909c82275efdb2a018ffbc26f2b49
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* modrinth-app: 0.9.0 -> 0.9.3

Diff:
https://github.com/modrinth/code/compare/refs/tags/v0.9.0...v0.9.3

* formatting

* Update pkgs/by-name/mo/modrinth-app-unwrapped/package.nix

Co-authored-by: Tom van Dijk <18gatenmaker6@gmail.com>

---------

Co-authored-by: Tom van Dijk <18gatenmaker6@gmail.com>
(cherry picked from commit c88c75010ed0f1e402d7c00ae90785d49cf11b6a)
---
 pkgs/by-name/mo/modrinth-app-unwrapped/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
index 695d42ca6ea0..fac32abcb273 100644
--- a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
+++ b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
@@ -19,20 +19,19 @@
 let
   pnpm = pnpm_9;
 in
-
 rustPlatform.buildRustPackage rec {
   pname = "modrinth-app-unwrapped";
-  version = "0.9.0";
+  version = "0.9.3";
 
   src = fetchFromGitHub {
     owner = "modrinth";
     repo = "code";
     tag = "v${version}";
-    hash = "sha256-uDG+WHeMY/quzF8mHBn5o8xod4/G5+S4/zD2lbqdN0M=";
+    hash = "sha256-h+zj4Hm7v8SU6Zy0rIWbOknXVdSDf8b1d4q6M12J5Lc=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-D9hkdliyKc8m9i2D9pG3keGmZsx+rzrgVXZws9Ot24I=";
+  cargoHash = "sha256-RrXSBgVh4UZFHcgUWhUjE7rEm/RZFDSDCpXS22gVjZ0=";
 
   pnpmDeps = pnpm.fetchDeps {
     inherit pname version src;
