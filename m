From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pymiele: 0.2.0 -> 0.3.6
Date: Fri, 11 Apr 2025 19:41:55 +0000
Message-ID: <397997.patch.e101a94b49ad@nixpkgs.nixlore.dev>
In-Reply-To: <397997@nixpkgs.nixlore.dev>
References: <397997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397997/commits/e101a94b49adb2bc044fa2e3140c492c43ad466b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymiele/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymiele/default.nix b/pkgs/development/python-modules/pymiele/default.nix
index 46025035e6a2..f45790aba2d0 100644
--- a/pkgs/development/python-modules/pymiele/default.nix
+++ b/pkgs/development/python-modules/pymiele/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pymiele";
-  version = "0.2.0";
+  version = "0.3.6";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-/iUpbvD77MURTltnStm47PEqXnfVuHf4m3+h9V2cn68=";
+    hash = "sha256-KXE9sLMEHh4F0n8awYkwG9zUhUJKpeKMKN9BL8gM+JQ=";
   };
 
   build-system = [ setuptools ];
