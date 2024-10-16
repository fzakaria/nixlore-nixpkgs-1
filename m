From: "Corinna Raab" <cor.rizzle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termscp: 0.15.0 -> 0.16.0
Date: Wed, 16 Oct 2024 13:25:51 +0000
Message-ID: <349034.patch.02b2ccb0bfb0@nixpkgs.nixlore.dev>
In-Reply-To: <349034@nixpkgs.nixlore.dev>
References: <349034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349034/commits/02b2ccb0bfb0b98837afcb9fe2896cbbeed51975
X-GitHub-Login: cor-rizzle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/veeso/termscp/compare/refs/tags/v0.15.0...v0.16.0

Changelog: https://github.com/veeso/termscp/blob/v0.16.0/CHANGELOG.md
---
 pkgs/tools/networking/termscp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/termscp/default.nix b/pkgs/tools/networking/termscp/default.nix
index fedef1f3c691..9f180bb7fce8 100644
--- a/pkgs/tools/networking/termscp/default.nix
+++ b/pkgs/tools/networking/termscp/default.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "termscp";
-  version = "0.15.0";
+  version = "0.16.0";
 
   src = fetchFromGitHub {
     owner = "veeso";
     repo = "termscp";
     rev = "refs/tags/v${version}";
-    hash = "sha256-/WYhwt/GAULX/UY1GyqzauaMRlVuvAwwS0DNfYB7aD4=";
+    hash = "sha256-o5RPizjsYJJ1smIALKj3wruuOXgdCv0WEkEUT0qkLIg=";
   };
 
-  cargoHash = "sha256-OqrJpVb9EF22OGP5SOIfEUg66+T96qcN3GH+fs72+7A=";
+  cargoHash = "sha256-6Mi+JG/L1Do9ruEZEYWwZqLOAFrQIqW2eHMLikAtjR4=";
 
   nativeBuildInputs = [
     pkg-config
