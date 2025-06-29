From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] homebox: 0.20.1 -> 0.20.2
Date: Sun, 29 Jun 2025 20:07:30 +0000
Message-ID: <421105.patch.0903c1205787@nixpkgs.nixlore.dev>
In-Reply-To: <421105@nixpkgs.nixlore.dev>
References: <421105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421105/commits/0903c1205787e0699523eef288a41cea15d3e3a1
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/sysadminsmedia/homebox/releases/tag/v0.20.2
---
 pkgs/by-name/ho/homebox/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ho/homebox/package.nix b/pkgs/by-name/ho/homebox/package.nix
index 8b3dfa3f00b7..6d39ee150f5c 100644
--- a/pkgs/by-name/ho/homebox/package.nix
+++ b/pkgs/by-name/ho/homebox/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGo124Module,
+  buildGoModule,
   fetchFromGitHub,
   pnpm_9,
   nodejs,
@@ -11,15 +11,15 @@
 }:
 let
   pname = "homebox";
-  version = "0.20.1";
+  version = "0.20.2";
   src = fetchFromGitHub {
     owner = "sysadminsmedia";
     repo = "homebox";
-    rev = "v${version}";
-    hash = "sha256-QP9Tp9/ooRDVuP228cOqR8LAaSkrr9dumrw7Y9wZ51s=";
+    tag = "v${version}";
+    hash = "sha256-6AJYC5SIITLBgYOq8TdwxAvRcyg8MOoA7WUDar9jSxM=";
   };
 in
-buildGo124Module {
+buildGoModule {
   inherit pname version src;
 
   vendorHash = "sha256-GTSFpfql0ebXtZC3LeIZo8VbCZdsbemNK5EarDTRAf0=";
