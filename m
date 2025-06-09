From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.cogapp: 3.4.1 -> 3.5.0
Date: Mon, 09 Jun 2025 11:51:44 +0000
Message-ID: <415283.patch.76768afcd383@nixpkgs.nixlore.dev>
In-Reply-To: <415283@nixpkgs.nixlore.dev>
References: <415283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415283/commits/76768afcd3833f61fc515dd84457536eccf3af57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cogapp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cogapp/default.nix b/pkgs/development/python-modules/cogapp/default.nix
index c6f669c8ad56..befccc220486 100644
--- a/pkgs/development/python-modules/cogapp/default.nix
+++ b/pkgs/development/python-modules/cogapp/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "cogapp";
-  version = "3.4.1";
+  version = "3.5.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-qAbV254xihotP86YgAgXkWjn2xPl5VsZt5dj+budKYI=";
+    hash = "sha256-8ZDEoPBLs4kyCmaLxxsTsLiGwKoc+o56lb1++RLg47E=";
   };
 
   nativeBuildInputs = [ setuptools ];
