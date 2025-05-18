From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reverse-geocode: 1.6.5 -> 1.6.6
Date: Sun, 18 May 2025 08:36:52 +0000
Message-ID: <408291.patch.2c9b76a96ad9@nixpkgs.nixlore.dev>
In-Reply-To: <408291@nixpkgs.nixlore.dev>
References: <408291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408291/commits/2c9b76a96ad99001a265202cdd7d64185fd428c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reverse-geocode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reverse-geocode/default.nix b/pkgs/development/python-modules/reverse-geocode/default.nix
index 8c87d9b7c5b0..04b6ff052ac2 100644
--- a/pkgs/development/python-modules/reverse-geocode/default.nix
+++ b/pkgs/development/python-modules/reverse-geocode/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "reverse-geocode";
-  version = "1.6.5";
+  version = "1.6.6";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "reverse_geocode";
     inherit version;
-    hash = "sha256-AyqkLnbHa8ZylVfrJHpsxLeBfLTl6u9IQ3EV8grXrkE=";
+    hash = "sha256-FBZYFYFsxjnddOtmCnTkZK7rzR0IFN50qJfWIHHJnyo=";
   };
 
   build-system = [ setuptools ];
