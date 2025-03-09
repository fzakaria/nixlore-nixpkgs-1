From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ago: 0.0.95 -> 0.1.0
Date: Sun, 09 Mar 2025 15:08:38 +0000
Message-ID: <388445.patch.5fa519a3ce19@nixpkgs.nixlore.dev>
In-Reply-To: <388445@nixpkgs.nixlore.dev>
References: <388445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388445/commits/5fa519a3ce194641a9ca697502e47efb3b650d86
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ago/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ago/default.nix b/pkgs/development/python-modules/ago/default.nix
index ba9fb23a2ce9..84fe44d20d47 100644
--- a/pkgs/development/python-modules/ago/default.nix
+++ b/pkgs/development/python-modules/ago/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "ago";
-  version = "0.0.95";
+  version = "0.1.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-0gEPXqw99UTsSOwRYQLgaFkaNFsaWA8ylz24pQX8p0Q=";
+    hash = "sha256-FWBBWXEcR+CPISUfKL+0ODlCCHU1Zg2+ZAsvYZP5K+Q=";
   };
 
   build-system = [ setuptools ];
