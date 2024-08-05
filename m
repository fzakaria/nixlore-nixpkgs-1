From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.myst-docutils: 3.0.1 -> 4.0.0
Date: Mon, 05 Aug 2024 15:27:19 +0000
Message-ID: <332510.patch.990cc452259c@nixpkgs.nixlore.dev>
In-Reply-To: <332510@nixpkgs.nixlore.dev>
References: <332510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332510/commits/990cc452259c418e244e4b49865d27c6d2a46239
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/myst-docutils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/myst-docutils/default.nix b/pkgs/development/python-modules/myst-docutils/default.nix
index e342450c0e45..4218348b0707 100644
--- a/pkgs/development/python-modules/myst-docutils/default.nix
+++ b/pkgs/development/python-modules/myst-docutils/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage rec {
   pname = "myst-docutils";
-  version = "3.0.1";
+  version = "4.0.0";
   format = "pyproject";
 
   src = fetchPypi {
     pname = "myst_docutils";
     inherit version;
-    hash = "sha256-alQvF0OWNjDck022ORJ1Nl4t1jgzMZKEbJxPHsrmBcI=";
+    hash = "sha256-TuJyxDxPknX6a13aEu24BtoLb/IOjluI+zIBttgeWY8=";
   };
 
   nativeBuildInputs = [ flit-core ];
