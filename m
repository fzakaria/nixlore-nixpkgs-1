From: "Phil Kulak" <phil@kulak.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] river-filtile: 1.1.0 -> 1.2.0
Date: Sun, 25 Feb 2024 17:09:01 +0000
Message-ID: <291392.patch.eb3addea3c3a@nixpkgs.nixlore.dev>
In-Reply-To: <291392@nixpkgs.nixlore.dev>
References: <291392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291392/commits/eb3addea3c3a6c8bd843f6eca41b7d32f6312aaa
X-GitHub-Login: pkulak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river-filtile/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/river-filtile/package.nix b/pkgs/by-name/ri/river-filtile/package.nix
index ee8259dbc443..ce7883c0b8bd 100644
--- a/pkgs/by-name/ri/river-filtile/package.nix
+++ b/pkgs/by-name/ri/river-filtile/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "river-filtile";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "pkulak";
     repo = "filtile";
     rev = "v${version}";
-    hash = "sha256-51lrmti5/fTJpl0eF4BRvosT76wWfWdYI1yJJahi0Aw=";
+    hash = "sha256-Zcn0hjq4bJ1V5fwaMUq3XSlGaG9QdwsVxN3aHBKAgZs=";
   };
 
-  cargoHash = "sha256-KWapy2p9kVzgx5oqCo0+7DNaVlDaHYHNi8Mra2I13DQ=";
+  cargoHash = "sha256-xA0k9FS8GjI5945uztwcUOJwEFJcBeWgEZTOu0Xocno=";
 
   nativeBuildInputs = [
     pkg-config
