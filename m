From: "Kevin Cotrone" <kevincotrone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update hash for python bootstrap build
Date: Wed, 17 Apr 2024 19:43:22 +0000
Message-ID: <304879.patch.09ad7aaffd92@nixpkgs.nixlore.dev>
In-Reply-To: <304879@nixpkgs.nixlore.dev>
References: <304879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304879/commits/09ad7aaffd920d5817fc56f77ab5ddd1628cbe08
X-GitHub-Login: cotrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/build/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/build/default.nix b/pkgs/development/python-modules/build/default.nix
index 7d56257a377d..b3c33db4c570 100644
--- a/pkgs/development/python-modules/build/default.nix
+++ b/pkgs/development/python-modules/build/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "pypa";
     repo = "build";
     rev = "refs/tags/${version}";
-    hash = "sha256-SGWpm+AGIfqKMpDfmz2aMYmcs+XVREbHIXSuU4R7U/k=";
+    hash = "sha256-qlt5+3XFesF9UuvJ+D4F/1KVZ3cov6sTitjufwAq73Q=";
   };
 
   postPatch = ''
