From: "Auguste Baum" <auguste.apple@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.woob: add `setuptools` to propagatedBuildInputs
Date: Sat, 11 May 2024 11:44:33 +0000
Message-ID: <310826.patch.d54bc0cb61d4@nixpkgs.nixlore.dev>
In-Reply-To: <310826@nixpkgs.nixlore.dev>
References: <310826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310826/commits/d54bc0cb61d4faf471eb3d6a22c1ef3b8d64aae4
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This resolves https://github.com/NixOS/nixpkgs/issues/310635
---
 pkgs/development/python-modules/woob/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/woob/default.nix b/pkgs/development/python-modules/woob/default.nix
index abc876b388a8..c5d647418fa1 100644
--- a/pkgs/development/python-modules/woob/default.nix
+++ b/pkgs/development/python-modules/woob/default.nix
@@ -56,6 +56,7 @@ buildPythonPackage rec {
     pyyaml
     requests
     rich
+    setuptools
     unidecode
   ];
 
