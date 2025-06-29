From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] splitcode: 0.31.2 -> 0.31.3
Date: Sun, 29 Jun 2025 15:49:01 +0000
Message-ID: <421033.patch.068033a13450@nixpkgs.nixlore.dev>
In-Reply-To: <421033@nixpkgs.nixlore.dev>
References: <421033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421033/commits/068033a134504c4ca235694e31167e8bf22b625a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/splitcode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/splitcode/package.nix b/pkgs/by-name/sp/splitcode/package.nix
index 5e59f7c88be9..7de43dca3747 100644
--- a/pkgs/by-name/sp/splitcode/package.nix
+++ b/pkgs/by-name/sp/splitcode/package.nix
@@ -8,7 +8,7 @@
   nix-update-script,
 }:
 let
-  version = "0.31.2";
+  version = "0.31.3";
 in
 stdenv.mkDerivation {
   pname = "splitcode";
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
     owner = "pachterlab";
     repo = "splitcode";
     tag = "v${version}";
-    hash = "sha256-fIx8EXdhkIkWmb86HKlUPSgsKvbGcrKsuNMWo8kU+Aw=";
+    hash = "sha256-EEYjBo52jPCSnv5WSGsXhfZEjsBCHdGerVPOZfShXBU=";
   };
 
   nativeBuildInputs = [ cmake ];
