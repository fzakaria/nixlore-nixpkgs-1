From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] base16-schemes: unstable-2024-06-21 -> unstable-2024-11-12
Date: Sat, 16 Nov 2024 04:59:02 +0000
Message-ID: <356361.patch.5671a5cd61be@nixpkgs.nixlore.dev>
In-Reply-To: <356361@nixpkgs.nixlore.dev>
References: <356361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356361/commits/5671a5cd61befaf607ea1d6a48e6b96887c9dbba
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/base16-schemes/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/base16-schemes/package.nix b/pkgs/by-name/ba/base16-schemes/package.nix
index b8b7da40212e..fbc438f8ccc0 100644
--- a/pkgs/by-name/ba/base16-schemes/package.nix
+++ b/pkgs/by-name/ba/base16-schemes/package.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "base16-schemes";
-  version = "unstable-2024-06-21";
+  version = "unstable-2024-11-12";
 
   src = fetchFromGitHub {
     owner = "tinted-theming";
     repo = "schemes";
-    rev = "ef9a4c3c384624694608adebf0993d7a3bed3cf2";
-    sha256 = "sha256-9i9IjZcjvinb/214x5YShUDBZBC2189HYs26uGy/Hck=";
+    rev = "61058a8d2e2bd4482b53d57a68feb56cdb991f0b";
+    sha256 = "sha256-Tp1BpaF5qRav7O2TsSGjCfgRzhiasu4IuwROR66gz1o=";
   };
 
   installPhase = ''
