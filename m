From: "Edgar Vincent" <e-v@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melodeon: 0.4.2 -> 0.4.3
Date: Mon, 18 Nov 2024 11:38:54 +0000
Message-ID: <356931.patch.6224134d7fa3@nixpkgs.nixlore.dev>
In-Reply-To: <356931@nixpkgs.nixlore.dev>
References: <356931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356931/commits/6224134d7fa37210978d13af96288628ea03445d
X-GitHub-Login: edgar-vincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/melodeon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/melodeon/package.nix b/pkgs/by-name/me/melodeon/package.nix
index 9deee8e44707..a1c0855676d1 100644
--- a/pkgs/by-name/me/melodeon/package.nix
+++ b/pkgs/by-name/me/melodeon/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "melodeon";
-  version = "0.4.2";
+  version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "CDrummond";
     repo = "melodeon";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-CwJd77FAEcfCvxHeh3V1SIsgSam3S5WtpSLj9WrOOyI=";
+    hash = "sha256-Og0o4Iy0mvGE7H5IY9h7uo7w64jZjXtdsGd4ApYO8oU=";
     fetchSubmodules = true;
   };
 
