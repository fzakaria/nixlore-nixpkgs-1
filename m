From: "unlsycn" <unlsycn@unlsycn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mill: 0.12.2 -> 0.12.3
Date: Wed, 27 Nov 2024 04:39:21 +0000
Message-ID: <359491.patch.157c60782584@nixpkgs.nixlore.dev>
In-Reply-To: <359491@nixpkgs.nixlore.dev>
References: <359491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359491/commits/157c60782584034855a3093234dc86398b4901a7
X-GitHub-Login: unlsycn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: unlsycn <unlsycn@unlsycn.com>
---
 pkgs/by-name/mi/mill/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mill/package.nix b/pkgs/by-name/mi/mill/package.nix
index e5aa59546be2..c54a0fd1f76b 100644
--- a/pkgs/by-name/mi/mill/package.nix
+++ b/pkgs/by-name/mi/mill/package.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mill";
-  version = "0.12.2";
+  version = "0.12.3";
 
   src = fetchurl {
     url = "https://github.com/com-lihaoyi/mill/releases/download/${finalAttrs.version}/${finalAttrs.version}-assembly";
-    hash = "sha256-F2ZBywZOdrrDPgpBCXkMrelZEzzqceTQuH3ww8IH4Ns=";
+    hash = "sha256-hqzAuYadCciYPs/b6zloLUfrWF4rRtlBSMxSj7tLg7g=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
