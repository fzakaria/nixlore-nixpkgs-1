From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picom-pijulius: 8.2-unstable-2024-09-08 -> 8.2-unstable-2024-09-14
Date: Fri, 20 Sep 2024 09:24:09 +0000
Message-ID: <343220.patch.1aee51e5e780@nixpkgs.nixlore.dev>
In-Reply-To: <343220@nixpkgs.nixlore.dev>
References: <343220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343220/commits/1aee51e5e7808ce994b47b3f4eea1387e1b712cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picom-pijulius/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/picom-pijulius/package.nix b/pkgs/by-name/pi/picom-pijulius/package.nix
index 484df18f3f81..6cb67fe25999 100644
--- a/pkgs/by-name/pi/picom-pijulius/package.nix
+++ b/pkgs/by-name/pi/picom-pijulius/package.nix
@@ -9,13 +9,13 @@
 }:
 picom.overrideAttrs (previousAttrs: {
   pname = "picom-pijulius";
-  version = "8.2-unstable-2024-09-08";
+  version = "8.2-unstable-2024-09-14";
 
   src = fetchFromGitHub {
     owner = "pijulius";
     repo = "picom";
-    rev = "c7f7d6ed3858ca507ed8abd057d1039fc889940a";
-    hash = "sha256-LRUU516bfiN06mqLY7CWtrUmRubQ/ysPtciUNd/qGhA=";
+    rev = "0c46ea546d9c507e744612e80b25ef5dfa531855";
+    hash = "sha256-g/RknjZh5O2/3Plk1w8QnNywWZXZaABfunBY6XyixnA=";
   };
 
   buildInputs = (previousAttrs.buildInputs or [ ]) ++ [ pcre ];
