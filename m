From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crab-hole: 0.1.10 -> 0.1.11
Date: Sat, 04 Jan 2025 00:45:29 +0000
Message-ID: <370765.patch.e049eb22033a@nixpkgs.nixlore.dev>
In-Reply-To: <370765@nixpkgs.nixlore.dev>
References: <370765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370765/commits/e049eb22033ab76ba4941f8c90240936d3f2bae0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crab-hole/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crab-hole/package.nix b/pkgs/by-name/cr/crab-hole/package.nix
index 4ac3d3e7c0a6..46d81e0cc54d 100644
--- a/pkgs/by-name/cr/crab-hole/package.nix
+++ b/pkgs/by-name/cr/crab-hole/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "crab-hole";
-  version = "0.1.10";
+  version = "0.1.11";
 
   src = fetchFromGitHub {
     owner = "LuckyTurtleDev";
     repo = "crab-hole";
     tag = "v${version}";
-    hash = "sha256-OyZ+GkWU+OMnS6X7yk7H1e1MzfQQQkhOkoxUmWn6k7I=";
+    hash = "sha256-z3lwhcpX76OHBlDQLmd/SmRaZMEjdaAHmjzn6ucOudk=";
   };
 
-  cargoHash = "sha256-NeVCGN2ZIyrufa3geO8bbwV7ncenguftnr5SClRZLi8=";
+  cargoHash = "sha256-PDDw/5VRZWGzG2LhS7go0HvYhPO8PwBcsmlLWjBfP8Q=";
 
   meta = {
     description = "Pi-Hole clone written in Rust using Hickory DNS";
