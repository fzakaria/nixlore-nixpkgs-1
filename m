From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] muffin: 6.8.6 -> 6.8.8
Date: Sat, 12 Dec 2026 15:42:04 +0000
Message-ID: <601406.patch.8801995b52ac@nixpkgs.nixlore.dev>
In-Reply-To: <601406@nixpkgs.nixlore.dev>
References: <601406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601406/commits/8801995b52ac54cd594e26c4492442d916e400fd
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/muffin/compare/6.8.6...6.8.8
---
 pkgs/by-name/mu/muffin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/muffin/package.nix b/pkgs/by-name/mu/muffin/package.nix
index 4201103bfa48..516a3dd77367 100644
--- a/pkgs/by-name/mu/muffin/package.nix
+++ b/pkgs/by-name/mu/muffin/package.nix
@@ -46,7 +46,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "muffin";
-  version = "6.8.6";
+  version = "6.8.8";
 
   outputs = [
     "out"
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "linuxmint";
     repo = "muffin";
     rev = finalAttrs.version;
-    hash = "sha256-QgLBqb+VuYOxsAkiFw/leL8vQK6nlmIiYgTs2uHiIv8=";
+    hash = "sha256-opQ445w/er8ifWkboXIEbNlPhKNJItkWy8CkjZZp9qo=";
   };
 
   patches = [
