From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pyfwup: 0.5.0 -> 0.5.2
Date: Mon, 05 Aug 2024 23:24:58 +0000
Message-ID: <332596.patch.f8378d590905@nixpkgs.nixlore.dev>
In-Reply-To: <332596@nixpkgs.nixlore.dev>
References: <332596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332596/commits/f8378d5909058a4b9389cc36cd2c43ef317425fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfwup/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyfwup/default.nix b/pkgs/development/python-modules/pyfwup/default.nix
index 5203a2bcf98c..82ec5095ac2c 100644
--- a/pkgs/development/python-modules/pyfwup/default.nix
+++ b/pkgs/development/python-modules/pyfwup/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "pyfwup";
-  version = "0.5.0";
+  version = "0.5.2";
 
   pyproject = true;
 
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "greatscottgadgets";
     repo = "pyfwup";
     rev = "refs/tags/${version}";
-    hash = "sha256-HZaR7X19kWb8w/VcnRHReGPkUBQ/u89BjmkTPpayoxE=";
+    hash = "sha256-Kyc3f8beTg0W1+U7SvZuNPN1pdsco9rBUfoEtR7AI44=";
   };
 
   dependencies = [
