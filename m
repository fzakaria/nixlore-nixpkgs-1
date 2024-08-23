From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.okonomiyaki: 1.4.0 -> 2.0.0
Date: Fri, 23 Aug 2024 18:35:06 +0000
Message-ID: <336833.patch.06cc25858c21@nixpkgs.nixlore.dev>
In-Reply-To: <336833@nixpkgs.nixlore.dev>
References: <336833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336833/commits/06cc25858c212a77288b26c7a13052005e7eb671
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/okonomiyaki/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/okonomiyaki/default.nix b/pkgs/development/python-modules/okonomiyaki/default.nix
index 816b93c833a7..ddfdfe5ec425 100644
--- a/pkgs/development/python-modules/okonomiyaki/default.nix
+++ b/pkgs/development/python-modules/okonomiyaki/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "okonomiyaki";
-  version = "1.4.0";
+  version = "2.0.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "enthought";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-MEll1H7l41m8uz2/WK/Ilm7Dubg0uqYwe+ZgakO1aXQ=";
+    hash = "sha256-JQZhw0H4iSdxoyS6ODICJz1vAZsOISQitX7wTgSS1xc=";
   };
 
   propagatedBuildInputs = [
