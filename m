From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] otb: rename pname to trigger rebuild
Date: Sun, 01 Jun 2025 21:18:31 +0000
Message-ID: <413040.patch.f210a448aace@nixpkgs.nixlore.dev>
In-Reply-To: <413040@nixpkgs.nixlore.dev>
References: <413040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413040/commits/f210a448aace877ae4af13edad26306449da8182
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
index b30b092ae6c6..16c8071519d1 100644
--- a/pkgs/by-name/ot/otb/package.nix
+++ b/pkgs/by-name/ot/otb/package.nix
@@ -214,7 +214,7 @@ let
 
 in
 stdenv.mkDerivation (finalAttrs: {
-  pname = "otb";
+  pname = "otb-test";
   version = "10.0-unstable-2025-04-03";
 
   src = fetchFromGitHub {
