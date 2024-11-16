From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.zfec: 1.5.7.4 -> 1.6.0.0
Date: Sat, 16 Nov 2024 07:40:19 +0000
Message-ID: <356393.patch.24809c838f48@nixpkgs.nixlore.dev>
In-Reply-To: <356393@nixpkgs.nixlore.dev>
References: <356393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356393/commits/24809c838f488608938d02f4a89b83d6411bc31d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zfec/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zfec/default.nix b/pkgs/development/python-modules/zfec/default.nix
index dd12475d893d..07616470b31e 100644
--- a/pkgs/development/python-modules/zfec/default.nix
+++ b/pkgs/development/python-modules/zfec/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "zfec";
-  version = "1.5.7.4";
+  version = "1.6.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-EGmFchj4ur5AhEOXEnIIA6Ef6RsU8gvHepak5vThER8=";
+    hash = "sha256-xaGGHCU7USaYwuczrk2D9eLW6myIG32+ETNLaU51WgA=";
   };
 
   nativeBuildInputs = [ setuptools ];
