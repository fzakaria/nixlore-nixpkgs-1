From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] narsil: 7c20b01e055491e86a44201504e8d36873ef1822 -> af7c8c1b33ed0f331710c8ac3ad4a63ad37faacc
Date: Wed, 19 Mar 2025 17:02:44 +0000
Message-ID: <391320.patch.fd0345dbb64e@nixpkgs.nixlore.dev>
In-Reply-To: <391320@nixpkgs.nixlore.dev>
References: <391320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391320/commits/fd0345dbb64e24f3a4da03c9502f9389d8bdc6a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/narsil/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/narsil/package.nix b/pkgs/by-name/na/narsil/package.nix
index 82b97f698a8e..4ecf96e4bc79 100644
--- a/pkgs/by-name/na/narsil/package.nix
+++ b/pkgs/by-name/na/narsil/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "narsil";
-  version = "7c20b01e055491e86a44201504e8d36873ef1822";
+  version = "af7c8c1b33ed0f331710c8ac3ad4a63ad37faacc";
 
   src = fetchFromGitHub {
     owner = "NickMcConnell";
     repo = "NarSil";
     rev = version;
-    hash = "sha256-6J9WCWXhKiTRLiH08DTGzAXe8QZFQOLYJkfNVONgWU0=";
+    hash = "sha256-w/rXKD66Kx+XE1ItOwurf5XWE02OHirofVMUQqpf6WQ=";
   };
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=main" ]; };
