From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.rtslib-fb: 2.2.0 -> 2.2.2
Date: Fri, 14 Mar 2025 19:22:23 +0000
Message-ID: <389906.patch.e883fd4ec705@nixpkgs.nixlore.dev>
In-Reply-To: <389906@nixpkgs.nixlore.dev>
References: <389906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389906/commits/e883fd4ec7059df03649d16ebc7d5856bcb4fbe6
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rtslib-fb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rtslib-fb/default.nix b/pkgs/development/python-modules/rtslib-fb/default.nix
index cbe13f82d7ba..5606d5f26a42 100644
--- a/pkgs/development/python-modules/rtslib-fb/default.nix
+++ b/pkgs/development/python-modules/rtslib-fb/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "rtslib-fb";
-  version = "2.2.0";
+  version = "2.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "open-iscsi";
     repo = "rtslib-fb";
     tag = "v${version}";
-    hash = "sha256-lBYckQlnvIQ6lSENctYsMhzULi1MJAVUyF06Ul56LzA=";
+    hash = "sha256-FuXO/yGZBR+QRvB5s1tE77hjnisSfjjHSCPLvGJOYdM=";
   };
 
   build-system = [
