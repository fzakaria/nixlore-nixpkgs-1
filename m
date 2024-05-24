From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.sphinxcontrib-plantuml: add pythonImportsCheck
Date: Fri, 24 May 2024 04:21:15 +0000
Message-ID: <314177.patch.1a4934d100dc@nixpkgs.nixlore.dev>
In-Reply-To: <314177@nixpkgs.nixlore.dev>
References: <314177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314177/commits/1a4934d100dc441c558db8164aac911ae8582515
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinxcontrib-plantuml/default.nix           | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/sphinxcontrib-plantuml/default.nix b/pkgs/development/python-modules/sphinxcontrib-plantuml/default.nix
index f5cad295f308..0d4735caa6d0 100644
--- a/pkgs/development/python-modules/sphinxcontrib-plantuml/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-plantuml/default.nix
@@ -26,6 +26,8 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ plantuml ];
 
+  pythonImportsCheck = [ "sphinxcontrib.plantuml" ];
+
   # No tests included.
   doCheck = false;
 
