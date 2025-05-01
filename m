From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyfxa: 0.7.9 -> 0.8.0
Date: Thu, 01 May 2025 16:36:22 +0000
Message-ID: <403355.patch.9d4c9a65f1fb@nixpkgs.nixlore.dev>
In-Reply-To: <403355@nixpkgs.nixlore.dev>
References: <403355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403355/commits/9d4c9a65f1fb1e0d2d82e71901578a08200d9e5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfxa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyfxa/default.nix b/pkgs/development/python-modules/pyfxa/default.nix
index d3a4dcfac3ed..40c1b2a5e1aa 100644
--- a/pkgs/development/python-modules/pyfxa/default.nix
+++ b/pkgs/development/python-modules/pyfxa/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "pyfxa";
-  version = "0.7.9";
+  version = "0.8.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-dTsWFWaqX6YypNJz9WSlcxJlYOstmTu2ZgOG3RPSViw=";
+    hash = "sha256-9D4XdjajAkNNGhcXgytEKFhFuhlOuOvKp3/KeutD9MU=";
   };
 
   build-system = [ hatchling ];
