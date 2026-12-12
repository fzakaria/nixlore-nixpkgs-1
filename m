From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libknot: 3.6.2 -> 3.6.3
Date: Sat, 12 Dec 2026 02:10:31 +0000
Message-ID: <601130.patch.9d0510bd1eb9@nixpkgs.nixlore.dev>
In-Reply-To: <601130@nixpkgs.nixlore.dev>
References: <601130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601130/commits/9d0510bd1eb917842121e1a66aa70e83720c9fb4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libknot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libknot/default.nix b/pkgs/development/python-modules/libknot/default.nix
index 16e215edbb68..c64226f0e386 100644
--- a/pkgs/development/python-modules/libknot/default.nix
+++ b/pkgs/development/python-modules/libknot/default.nix
@@ -12,12 +12,12 @@
 
 buildPythonPackage rec {
   pname = "libknot";
-  version = "3.6.2";
+  version = "3.6.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-qJ5W6Ne6m0bXb5qHm/7FUffnw+K2RQg5MNrIoRMXoJ0=";
+    hash = "sha256-oeqVLU6Q1rpwpc7hZWMA1oylsoNhwIter72+R7oCInE=";
   };
 
   postPatch = ''
