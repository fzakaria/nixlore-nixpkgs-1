From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neko: 2.4.1 -> 2-4-1
Date: Fri, 13 Jun 2025 07:16:59 +0000
Message-ID: <416363.patch.b4beddfab53c@nixpkgs.nixlore.dev>
In-Reply-To: <416363@nixpkgs.nixlore.dev>
References: <416363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416363/commits/b4beddfab53ccaeb18c95ecbefdd6df08de69e4c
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
