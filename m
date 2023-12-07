From: "sunder" <evenquantity@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gi-crystal: v0.19.0 -> v0.20.1
Date: Thu, 07 Dec 2023 21:28:03 +0000
Message-ID: <272768.patch.804f659bf051@nixpkgs.nixlore.dev>
In-Reply-To: <272768@nixpkgs.nixlore.dev>
References: <272768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272768/commits/804f659bf051a12ea58aacfb73c673565c54ae20
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gi-crystal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/gi-crystal/default.nix b/pkgs/development/tools/gi-crystal/default.nix
index b5d66566a6ff..55f326ff4257 100644
--- a/pkgs/development/tools/gi-crystal/default.nix
+++ b/pkgs/development/tools/gi-crystal/default.nix
@@ -5,13 +5,13 @@
 }:
 crystal.buildCrystalPackage rec {
   pname = "gi-crystal";
-  version = "0.19.0";
+  version = "0.20.1";
 
   src = fetchFromGitHub {
     owner = "hugopl";
     repo = "gi-crystal";
     rev = "v${version}";
-    hash = "sha256-SwBzGAgs0cBbBYXtaJSDWjORE+vrvI5aKG9kaC9VA4o=";
+    hash = "sha256-m1YW8j3e9sROykX6a4NlQUd4xyW/Ie8u35i4EIu8Wr0=";
   };
 
   # Make sure gi-crystal picks up the name of the so or dylib and not the leading nix store path
