From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] todo-txt-cli: 2.12.0 -> 2.13.0
Date: Thu, 19 Dec 2024 12:47:28 +0000
Message-ID: <366521.patch.bd7512fd1bbc@nixpkgs.nixlore.dev>
In-Reply-To: <366521@nixpkgs.nixlore.dev>
References: <366521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366521/commits/bd7512fd1bbc355c3fd71c6c3160371b694926b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/todo-txt-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/todo-txt-cli/package.nix b/pkgs/by-name/to/todo-txt-cli/package.nix
index 926264480beb..29c2d2487f6e 100644
--- a/pkgs/by-name/to/todo-txt-cli/package.nix
+++ b/pkgs/by-name/to/todo-txt-cli/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
 }:
 let
-  version = "2.12.0";
+  version = "2.13.0";
 in
 stdenv.mkDerivation {
   pname = "todo.txt-cli";
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://github.com/ginatrapani/todo.txt-cli/releases/download/v${version}/todo.txt_cli-${version}.tar.gz";
-    sha256 = "0gni8nj3wwdf7nl98d1bpx064bz5xari65hb998qqr92h0n9pnp6";
+    sha256 = "sha256-07klQ0ApqsISITwQP7ZXOk+WDHTdRno++sm9mv6J0V8=";
   };
 
   installPhase = ''
