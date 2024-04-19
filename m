From: "Ksenia Portu" <ksenia.portu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] Update pkgs/development/python-modules/objprint/default.nix
Date: Fri, 19 Apr 2024 15:06:16 +0000
Message-ID: <305326.patch.b4566c080eeb@nixpkgs.nixlore.dev>
In-Reply-To: <305326@nixpkgs.nixlore.dev>
References: <305326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305326/commits/b4566c080eebe091a9dc060b07e1d3237abd51af
X-GitHub-Login: ksenia-portu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pol Dellaiera <pol.dellaiera@protonmail.com>
---
 pkgs/development/python-modules/objprint/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/objprint/default.nix b/pkgs/development/python-modules/objprint/default.nix
index 2fe909f91631..57b97dc17fa2 100644
--- a/pkgs/development/python-modules/objprint/default.nix
+++ b/pkgs/development/python-modules/objprint/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "gaogaotiantian";
     repo = "objprint";
     rev = "${version}";
-    sha256 = "sha256-IGYjDdi3JzYk53ITVOhVnm9EDsa+4HXSVtVUE3wQWTo=";
+    hash = "sha256-IGYjDdi3JzYk53ITVOhVnm9EDsa+4HXSVtVUE3wQWTo=";
   };
 
   # Extract the specific subdirectory within the repository
