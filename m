From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neko: 2.4.1 -> 2-4-1
Date: Wed, 02 Jul 2025 09:59:53 +0000
Message-ID: <421738.patch.f39b447e5a16@nixpkgs.nixlore.dev>
In-Reply-To: <421738@nixpkgs.nixlore.dev>
References: <421738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421738/commits/f39b447e5a16b189858a1dd16c0b5e79a036c0b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neko/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/neko/package.nix b/pkgs/by-name/ne/neko/package.nix
index 55db6a09336d..6ede15f850f7 100644
--- a/pkgs/by-name/ne/neko/package.nix
+++ b/pkgs/by-name/ne/neko/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation rec {
   pname = "neko";
-  version = "2.4.1";
+  version = "2-4-1";
 
   src = fetchFromGitHub {
     owner = "HaxeFoundation";
