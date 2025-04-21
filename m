From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ppft: 1.7.6.9 -> 1.7.7
Date: Mon, 21 Apr 2025 17:39:02 +0000
Message-ID: <400580.patch.4d40403620f9@nixpkgs.nixlore.dev>
In-Reply-To: <400580@nixpkgs.nixlore.dev>
References: <400580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400580/commits/4d40403620f9c4fc2d102e5bf3cea60d4485eb1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ppft/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ppft/default.nix b/pkgs/development/python-modules/ppft/default.nix
index b9616b0c9230..bffb83169ef7 100644
--- a/pkgs/development/python-modules/ppft/default.nix
+++ b/pkgs/development/python-modules/ppft/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "ppft";
-  version = "1.7.6.9";
+  version = "1.7.7";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-cxYcZ0dOqdgdBLza0WbTmc/z8ITV0twh691GwHW7wmU=";
+    hash = "sha256-8/d0SM/iTCuNIpa22HMigLJQQaPz4fVRhWxkUdPgG5Y=";
   };
 
   propagatedBuildInputs = [ six ];
