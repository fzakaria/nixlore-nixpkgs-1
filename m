From: "NiklasVousten" <24965952+NiklasVousten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crab-hole: 0.1.10 -> 0.1.12
Date: Wed, 08 Jan 2025 15:07:11 +0000
Message-ID: <372163.patch.1ecbf2b717cb@nixpkgs.nixlore.dev>
In-Reply-To: <372163@nixpkgs.nixlore.dev>
References: <372163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372163/commits/1ecbf2b717cba7b126e5b2fd84cb791ae8b6ae5d
X-GitHub-Login: NiklasVousten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/LuckyTurtleDev/crab-hole/compare/refs/tags/v0.1.10...v0.1.12
---
 pkgs/by-name/cr/crab-hole/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crab-hole/package.nix b/pkgs/by-name/cr/crab-hole/package.nix
index 4ac3d3e7c0a6..1bc7c1ac38ae 100644
--- a/pkgs/by-name/cr/crab-hole/package.nix
+++ b/pkgs/by-name/cr/crab-hole/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "crab-hole";
-  version = "0.1.10";
+  version = "0.1.12";
 
   src = fetchFromGitHub {
     owner = "LuckyTurtleDev";
     repo = "crab-hole";
     tag = "v${version}";
-    hash = "sha256-OyZ+GkWU+OMnS6X7yk7H1e1MzfQQQkhOkoxUmWn6k7I=";
+    hash = "sha256-HJQpzUdvjGhZnH5+qlgaekDpqSUmOhR30VPzg1lZIl0=";
   };
 
-  cargoHash = "sha256-NeVCGN2ZIyrufa3geO8bbwV7ncenguftnr5SClRZLi8=";
+  cargoHash = "sha256-6g5l4sQv8OsOLJZ/Vl3RLU8k/zx3Bj13STonsY2+lf0=";
 
   meta = {
     description = "Pi-Hole clone written in Rust using Hickory DNS";
