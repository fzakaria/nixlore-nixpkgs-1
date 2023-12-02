From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.garminconnect: modernize
Date: Sat, 02 Dec 2023 19:14:13 +0000
Message-ID: <271732.patch.455fee89c0f5@nixpkgs.nixlore.dev>
In-Reply-To: <271732@nixpkgs.nixlore.dev>
References: <271732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271732/commits/455fee89c0f5b5730a86a15d84e0508fa5edd15e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/garminconnect/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/garminconnect/default.nix b/pkgs/development/python-modules/garminconnect/default.nix
index c8163b537a2a..90b70e8906c8 100644
--- a/pkgs/development/python-modules/garminconnect/default.nix
+++ b/pkgs/development/python-modules/garminconnect/default.nix
@@ -11,7 +11,7 @@
 buildPythonPackage rec {
   pname = "garminconnect";
   version = "0.2.11";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.10";
 
