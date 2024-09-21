From: "ch4og" <mitanick@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] byedpi: 0.13.1 -> 0.14.1
Date: Sat, 21 Sep 2024 21:40:41 +0000
Message-ID: <343586.patch.df39685ff90a@nixpkgs.nixlore.dev>
In-Reply-To: <343586@nixpkgs.nixlore.dev>
References: <343586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343586/commits/df39685ff90a8090aa85f630557dd56bf27367e2
X-GitHub-Login: ch4og
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/by/byedpi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/by/byedpi/package.nix b/pkgs/by-name/by/byedpi/package.nix
index d081c059dcc7..bf8a27e8e2d3 100644
--- a/pkgs/by-name/by/byedpi/package.nix
+++ b/pkgs/by-name/by/byedpi/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "byedpi";
-  version = "0.13.1";
+  version = "0.14.1";
 
   src = fetchFromGitHub {
     owner = "hufrea";
     repo = "byedpi";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-Sf5Ik8+9nKhum4/faGf44Y/gQggldyRsFUVmd9XPKOA=";
+    hash = "sha256-JdL+3ETNxaEtOLUhgLSABL9C8w/EM4Ay37OXU5jLCFA=";
   };
 
   installPhase = ''
