From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deltatouch: 1.10.2 -> 1.14.3
Date: Tue, 08 Apr 2025 23:34:28 +0000
Message-ID: <397237.patch.f1b4c9081205@nixpkgs.nixlore.dev>
In-Reply-To: <397237@nixpkgs.nixlore.dev>
References: <397237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397237/commits/f1b4c9081205e97954de04cde326813f87255597
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://codeberg.org/lk108/deltatouch/compare/v1.10.2...v1.14.3

Changelog: https://codeberg.org/lk108/deltatouch/src/tag/v1.14.3/CHANGELOG
---
 pkgs/by-name/de/deltatouch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/deltatouch/package.nix b/pkgs/by-name/de/deltatouch/package.nix
index 7b2d061fe88a..d2dfbb4ce306 100644
--- a/pkgs/by-name/de/deltatouch/package.nix
+++ b/pkgs/by-name/de/deltatouch/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "deltatouch";
-  version = "1.10.2";
+  version = "1.14.3";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "lk108";
     repo = "deltatouch";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-QcrBo7lrMYkOZGSyS5fLAwNxZwKFrylU5P5my2Jl93k=";
+    hash = "sha256-vumMAMm9+dKlmi5a6ehIDePpQKkco/smYSM1K/QiXu4=";
   };
 
   nativeBuildInputs = [
