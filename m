From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spade: 0.13.0 -> 0.14.0
Date: Fri, 27 Jun 2025 02:11:58 +0000
Message-ID: <420405.patch.52e602dfb942@nixpkgs.nixlore.dev>
In-Reply-To: <420405@nixpkgs.nixlore.dev>
References: <420405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420405/commits/52e602dfb94205843b2c9b8aa23aaf2fd372c9d1
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/spade-lang/spade/-/blob/v0.14.0/CHANGELOG.md
---
 pkgs/by-name/sp/spade/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spade/package.nix b/pkgs/by-name/sp/spade/package.nix
index 657976b3d2cb..0b4de2cf9149 100644
--- a/pkgs/by-name/sp/spade/package.nix
+++ b/pkgs/by-name/sp/spade/package.nix
@@ -16,19 +16,19 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "spade";
-  version = "0.13.0";
+  version = "0.14.0";
 
   src = fetchFromGitLab {
     owner = "spade-lang";
     repo = "spade";
     rev = "v${version}";
-    hash = "sha256-eWeEbwIm+PC0XHmvV3xZqUIcA01arnalbGFtPTUP9tg=";
+    hash = "sha256-YcskJNcYg7X8iOanlUP5cx+pH3NzEGLJ68sdtMS7GUk=";
     # only needed for vatch, which contains test data
     fetchSubmodules = true;
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-YMUeHr9eUOYIcO7PbaFgZa0Ib10GMF+jT10ZCSG7PNo=";
+  cargoHash = "sha256-+jhEWqADXWyTElQbBPCp94mPn+YbfJvqOJxQBAmAt5M=";
 
   # TODO: somehow respect https://nixos.org/manual/nixpkgs/stable/#var-passthru-updateScript-commit
   passthru.updateScript = _experimental-update-script-combinators.sequence [
