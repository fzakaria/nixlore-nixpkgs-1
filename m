From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python312Packages.pycycling: 0.4.0 -> 0.4.1
Date: Thu, 30 Jan 2025 22:44:21 +0000
Message-ID: <378144.patch.c22aee92bb23@nixpkgs.nixlore.dev>
In-Reply-To: <378144@nixpkgs.nixlore.dev>
References: <378144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378144/commits/c22aee92bb2307ba67d73f39aa6f67ef62f01e2a
X-GitHub-Login: coat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycycling/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycycling/default.nix b/pkgs/development/python-modules/pycycling/default.nix
index 6f277cffc8ff..86f1ddb0b925 100644
--- a/pkgs/development/python-modules/pycycling/default.nix
+++ b/pkgs/development/python-modules/pycycling/default.nix
@@ -8,11 +8,11 @@
 
 buildPythonPackage rec {
   pname = "pycycling";
-  version = "0.4.0";
+  version = "0.4.1";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-yi3ZcyhhOtHp46MK0R15/dic+b1oYjy4tFVRH3ssbE8=";
+    hash = "sha256-7vOjkXZ/IrsJ9JyqkbaeNcB59ZyfHQJLit5yPHoBUH4=";
   };
 
   build-system = [ setuptools ];
