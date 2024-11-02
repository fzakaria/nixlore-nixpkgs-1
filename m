From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.pyupgrade: 3.15.0 -> 3.19.0
Date: Sat, 02 Nov 2024 17:32:04 +0000
Message-ID: <353178.patch.db3269c46b37@nixpkgs.nixlore.dev>
In-Reply-To: <353178@nixpkgs.nixlore.dev>
References: <353178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353178/commits/db3269c46b37dc880ea758710e68ad71f61610d6
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/asottile/pyupgrade/compare/v3.15.0...v3.19.0
---
 pkgs/development/python-modules/pyupgrade/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyupgrade/default.nix b/pkgs/development/python-modules/pyupgrade/default.nix
index f5a4ad76af47..9ee0a24e60bd 100644
--- a/pkgs/development/python-modules/pyupgrade/default.nix
+++ b/pkgs/development/python-modules/pyupgrade/default.nix
@@ -9,16 +9,16 @@
 
 buildPythonPackage rec {
   pname = "pyupgrade";
-  version = "3.15.0";
+  version = "3.19.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "asottile";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-n6WlJc7Hh7SArJ8Z0fikxidtpXaPQvKTDGn6HukL2q8=";
+    hash = "sha256-uArlT6g7kV94HzCRsiGKZP6/1v8OYUN8OZfZPERzE60=";
   };
 
   propagatedBuildInputs = [ tokenize-rt ];
