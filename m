From: "Thomas Sowell" <tom@ldtlb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evsieve: 1.3.1 -> 1.4.0
Date: Wed, 01 Nov 2023 04:21:08 +0000
Message-ID: <264730.patch.23ec7571e74f@nixpkgs.nixlore.dev>
In-Reply-To: <264730@nixpkgs.nixlore.dev>
References: <264730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264730/commits/23ec7571e74f634ceed351359c583549a7476f3a
X-GitHub-Login: tsowell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/KarsMulder/evsieve/compare/v1.3.1...v1.4.0

Changelog: https://github.com/KarsMulder/evsieve/releases/tag/v1.4.0
---
 pkgs/tools/inputmethods/evsieve/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/inputmethods/evsieve/default.nix b/pkgs/tools/inputmethods/evsieve/default.nix
index 4497448cad12..de18668e7475 100644
--- a/pkgs/tools/inputmethods/evsieve/default.nix
+++ b/pkgs/tools/inputmethods/evsieve/default.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "evsieve";
-  version = "1.3.1";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "KarsMulder";
     repo = "evsieve";
     rev = "v${version}";
-    hash = "sha256-R/y3iyKGE4dzAyNnDwrMCr8JFshYJwNcgHQ8UbtuRj8=";
+    hash = "sha256-UV5m8DmFtkCU/DoBJNBCdvhU/jYtU5+WnnhKwxZNl9g=";
   };
 
-  cargoHash = "sha256-jkm+mAHejCBZFalUbJNaIxtIl2kwnlPR2wsaYlcfSz8=";
+  cargoHash = "sha256-Bug25xK3YYQ3YjrUXlgWaVUPn87V3N/8XikqwYL/sUg=";
 
   buildInputs = [ libevdev ];
 
