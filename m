From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python312Packages.widlparser: 1.0.12 -> 1.1.5
Date: Sat, 02 Nov 2024 14:30:05 +0000
Message-ID: <353139.patch.42a9eafab012@nixpkgs.nixlore.dev>
In-Reply-To: <353139@nixpkgs.nixlore.dev>
References: <353139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353139/commits/42a9eafab012c34225cc732423acb38265be4742
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/plinss/widlparser/compare/v1.0.12...v1.1.5
---
 pkgs/development/python-modules/widlparser/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/widlparser/default.nix b/pkgs/development/python-modules/widlparser/default.nix
index 688c14a024dc..f9a0a3558f32 100644
--- a/pkgs/development/python-modules/widlparser/default.nix
+++ b/pkgs/development/python-modules/widlparser/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "widlparser";
-  version = "1.0.12";
+  version = "1.1.5";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -18,12 +18,9 @@ buildPythonPackage rec {
     owner = "plinss";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-T17fDWYd1naza/ao7kXWGcRIl2fzL1/Z9SaJiutZzqk=";
+    hash = "sha256-G5N29K0/ByfKwP1XfxZH9u/5x361JD/8qAD6eZaySnU=";
   };
 
-  postPatch = ''
-    sed -i -e 's/0.0.0/${version}/' setup.py
-  '';
 
   propagatedBuildInputs = [ typing-extensions ];
 
