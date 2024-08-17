From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cosmic-protocols: 0-unstable-2024-01-11 -> 0-unstable-2024-07-31
Date: Sat, 17 Aug 2024 15:04:09 +0000
Message-ID: <335390.patch.ebb172b7319b@nixpkgs.nixlore.dev>
In-Reply-To: <335390@nixpkgs.nixlore.dev>
References: <335390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335390/commits/ebb172b7319bd1983a9033f70883dfd1f4989d91
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-protocols/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-protocols/package.nix b/pkgs/by-name/co/cosmic-protocols/package.nix
index 81c517b36998..d6dfefc4127f 100644
--- a/pkgs/by-name/co/cosmic-protocols/package.nix
+++ b/pkgs/by-name/co/cosmic-protocols/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "cosmic-protocols";
-  version = "0-unstable-2024-01-11";
+  version = "0-unstable-2024-07-31";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = pname;
-    rev = "e65fa5e2bb47e51656221657049bd3f88ae9dae5";
-    hash = "sha256-vj7Wm1uJ5ULvGNEwKznNhujCZQiuntsWMyKQbIVaO/Q=";
+    rev = "de2fead49d6af3a221db153642e4d7c2235aafc4";
+    hash = "sha256-qgo8FMKo/uCbhUjfykRRN8KSavbyhZpu82M8npLcIPI=";
   };
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
