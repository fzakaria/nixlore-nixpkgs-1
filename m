From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.stripe: 11.6.0 -> 12.0.1
Date: Sun, 06 Apr 2025 01:52:29 +0000
Message-ID: <396460.patch.47cb5fa2e0cc@nixpkgs.nixlore.dev>
In-Reply-To: <396460@nixpkgs.nixlore.dev>
References: <396460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396460/commits/47cb5fa2e0cc0a1f715a353d1fccb9dec557c762
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stripe/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stripe/default.nix b/pkgs/development/python-modules/stripe/default.nix
index 42b7fac621ec..a8dfe2f6dd5a 100644
--- a/pkgs/development/python-modules/stripe/default.nix
+++ b/pkgs/development/python-modules/stripe/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "stripe";
-  version = "11.6.0";
+  version = "12.0.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-DO18ziOmyxo5PIah9/lDXJ2Drny9VWNihoyvYstEqSw=";
+    hash = "sha256-P8fMGQlG2OvMW2N+fgTzh9YbnFFWqJYZo7qQcErAnUo=";
   };
 
   build-system = [ setuptools ];
