From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vesktop: add cacert to pnpmDeps derivation
Date: Mon, 20 Nov 2023 16:48:29 +0000
Message-ID: <268758.patch.d86d781cb3db@nixpkgs.nixlore.dev>
In-Reply-To: <268758@nixpkgs.nixlore.dev>
References: <268758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268758/commits/d86d781cb3db8861b58ec2821c80d797a596fd80
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/ve/vesktop/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index 0094284f814b..afc65508fb4f 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -14,6 +14,7 @@
 , libicns
 , jq
 , moreutils
+, cacert
 , nodePackages
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -39,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
         jq
         moreutils
         nodePackages.pnpm
+        cacert
       ];
 
       pnpmPatch = builtins.toJSON {
