From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bloodhound-py: 1.7.2 -> 1.8.0
Date: Fri, 10 Jan 2025 14:25:56 +0000
Message-ID: <372665.patch.120677bc5c1b@nixpkgs.nixlore.dev>
In-Reply-To: <372665@nixpkgs.nixlore.dev>
References: <372665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372665/commits/120677bc5c1ba99505cd5711b186489350674fe7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bloodhound-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bloodhound-py/default.nix b/pkgs/development/python-modules/bloodhound-py/default.nix
index f2e955550274..cc220be37f7b 100644
--- a/pkgs/development/python-modules/bloodhound-py/default.nix
+++ b/pkgs/development/python-modules/bloodhound-py/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "bloodhound-py";
-  version = "1.7.2";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "bloodhound";
-    hash = "sha256-USZU19dLppoq19+JMFtiojyJk6bj96nP2JQDq7JFkHM=";
+    hash = "sha256-Ne0PH92isdeaTp2JHKvixVMJoydDru0W2IXz2An0CbM=";
   };
 
   nativeBuildInputs = [ setuptools ];
