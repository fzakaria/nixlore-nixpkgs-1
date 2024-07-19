From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pylsp-rope: minor cosmetic change
Date: Fri, 19 Jul 2024 11:36:59 +0000
Message-ID: <328410.patch.ff75c1337c61@nixpkgs.nixlore.dev>
In-Reply-To: <328410@nixpkgs.nixlore.dev>
References: <328410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328410/commits/ff75c1337c616fa4eb7c368fcc147e08824b4ab1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylsp-rope/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pylsp-rope/default.nix b/pkgs/development/python-modules/pylsp-rope/default.nix
index b6baeb4934f3..34b4a229e25e 100644
--- a/pkgs/development/python-modules/pylsp-rope/default.nix
+++ b/pkgs/development/python-modules/pylsp-rope/default.nix
@@ -4,6 +4,7 @@
   pythonOlder,
   fetchFromGitHub,
 
+  # dependencies
   rope,
   python-lsp-server,
 
@@ -25,7 +26,7 @@ buildPythonPackage rec {
     hash = "sha256-Mr+mWRvOXoy7+SosMae80o0V1jBMn1dEoGmaR/BGHrc=";
   };
 
-  propagatedBuildInputs = [
+  dependencies = [
     rope
     python-lsp-server
   ];
