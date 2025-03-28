From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nu_scripts: 0-unstable-2025-03-13 -> 0-unstable-2025-03-23
Date: Fri, 28 Mar 2025 01:16:48 +0000
Message-ID: <393879.patch.342cbe397059@nixpkgs.nixlore.dev>
In-Reply-To: <393879@nixpkgs.nixlore.dev>
References: <393879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393879/commits/342cbe397059930fde590e07ac1c6fd70bb08d5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nu_scripts/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nu_scripts/package.nix b/pkgs/by-name/nu/nu_scripts/package.nix
index 6ad760141faa..690cb3429b44 100644
--- a/pkgs/by-name/nu/nu_scripts/package.nix
+++ b/pkgs/by-name/nu/nu_scripts/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "nu_scripts";
-  version = "0-unstable-2025-03-13";
+  version = "0-unstable-2025-03-23";
 
   src = fetchFromGitHub {
     owner = "nushell";
     repo = pname;
-    rev = "861a99779d31010ba907e4d6aaf7b1629b9eb775";
-    hash = "sha256-L/ySTOTGijpu+6Bncg+Rn7MBd/R5liSSPLlfoQvg7ps=";
+    rev = "e956708244820d2b98620ef0ed10e63cb7d42b3a";
+    hash = "sha256-fzQ8f6mB7cVRbwVOCxPD/4nFmI3s5mXzJagn8us6ngA=";
   };
 
   installPhase = ''
