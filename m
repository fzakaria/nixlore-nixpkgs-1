From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.okta: 2.9.7 -> 2.9.8
Date: Fri, 09 Aug 2024 02:41:27 +0000
Message-ID: <333354.patch.53e8c6b9d958@nixpkgs.nixlore.dev>
In-Reply-To: <333354@nixpkgs.nixlore.dev>
References: <333354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333354/commits/53e8c6b9d95858d85ae9be8a00cb7258af77dcc0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/okta/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/okta/default.nix b/pkgs/development/python-modules/okta/default.nix
index 6a0331c36a17..42d459d56230 100644
--- a/pkgs/development/python-modules/okta/default.nix
+++ b/pkgs/development/python-modules/okta/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "okta";
-  version = "2.9.7";
+  version = "2.9.8";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-wW3QiWcyH9byMywsRAdWLulFUagouWM87vMJtQ+q2UE=";
+    hash = "sha256-RDnRiPsc4p5yI9jFzOtRI+r00tvska8x4uCSjl+cWvo=";
   };
 
   propagatedBuildInputs = [
