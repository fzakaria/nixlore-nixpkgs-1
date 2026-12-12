From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] art: 1.26.11 -> 1.26.12
Date: Sat, 12 Dec 2026 15:16:45 +0000
Message-ID: <601397.patch.31c2f6dc9737@nixpkgs.nixlore.dev>
In-Reply-To: <601397@nixpkgs.nixlore.dev>
References: <601397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601397/commits/31c2f6dc97371053a0940ba74e185167eb5b8d35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/art/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/art/package.nix b/pkgs/by-name/ar/art/package.nix
index c47a6f717b3e..c43b65c5ebef 100644
--- a/pkgs/by-name/ar/art/package.nix
+++ b/pkgs/by-name/ar/art/package.nix
@@ -39,13 +39,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "art";
-  version = "1.26.11";
+  version = "1.26.12";
 
   src = fetchFromGitHub {
     owner = "artraweditor";
     repo = "ART";
     tag = finalAttrs.version;
-    hash = "sha256-K8cnAnYbRKzEIoo98QsWn4Z4Sstnr2rAsB5+OZoTb+8=";
+    hash = "sha256-KmqKyHoDW5lFHpAs4AgddOmxjQyVTGYhzH8yr531xDY=";
   };
 
   # Fix the build with CMake 4.
