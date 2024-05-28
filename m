From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.esper: 3.2 -> 3.3
Date: Tue, 28 May 2024 16:24:48 +0000
Message-ID: <315395.patch.83edd951503a@nixpkgs.nixlore.dev>
In-Reply-To: <315395@nixpkgs.nixlore.dev>
References: <315395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315395/commits/83edd951503af6e4fc6750d188528a37edf4a870
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/esper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/esper/default.nix b/pkgs/development/python-modules/esper/default.nix
index f07667238231..eefabc28e4a0 100644
--- a/pkgs/development/python-modules/esper/default.nix
+++ b/pkgs/development/python-modules/esper/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "esper";
-  version = "3.2";
+  version = "3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "benmoran56";
     repo = "esper";
     rev = "refs/tags/v${version}";
-    hash = "sha256-oH3POxrQPge9BZHG5Y/n9/sWjiCA19mqpoCZfPM6BzA=";
+    hash = "sha256-DZAF2B40ulSn2MQadklT32Svcm1j0e/hIxrxISO07TI=";
   };
 
   build-system = [ flit-core ];
