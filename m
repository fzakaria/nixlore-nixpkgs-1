From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nelua: 0-unstable-2024-10-18 -> 0-unstable-2024-12-05
Date: Sat, 07 Dec 2024 09:23:40 +0000
Message-ID: <362738.patch.0b0613a2ebb3@nixpkgs.nixlore.dev>
In-Reply-To: <362738@nixpkgs.nixlore.dev>
References: <362738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362738/commits/0b0613a2ebb3fa0772e5180826131d1bc1cf7066
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nelua/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nelua/package.nix b/pkgs/by-name/ne/nelua/package.nix
index 2a3bd7a768ef..d0102c38e3e5 100644
--- a/pkgs/by-name/ne/nelua/package.nix
+++ b/pkgs/by-name/ne/nelua/package.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "nelua";
-  version = "0-unstable-2024-10-18";
+  version = "0-unstable-2024-12-05";
 
   src = fetchFromGitHub {
     owner = "edubart";
     repo = "nelua-lang";
-    rev = "038c45f19842d7b18c32b6b4f7e631e15d77d453";
-    hash = "sha256-Qnr+A4nYPnBLUxNGRbUwEwuw2POV0AKXtpKKYcLtF1M=";
+    rev = "841e6e9cf2cd64cabff87f1387d681df1818e4a6";
+    hash = "sha256-kXP/yV1gJByKp2C6lEHzXYzngkFghPGYTVJd54YuaGU=";
   };
 
   postPatch = ''
