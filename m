From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyviz-comms: 3.0.4 -> 3.0.6
Date: Tue, 17 Jun 2025 14:34:35 +0000
Message-ID: <417559.patch.6e14a26b4006@nixpkgs.nixlore.dev>
In-Reply-To: <417559@nixpkgs.nixlore.dev>
References: <417559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417559/commits/6e14a26b40064d6ea76155cfde200f2e07ea6e50
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyviz-comms/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyviz-comms/default.nix b/pkgs/development/python-modules/pyviz-comms/default.nix
index c41977d9df07..068022c598fb 100644
--- a/pkgs/development/python-modules/pyviz-comms/default.nix
+++ b/pkgs/development/python-modules/pyviz-comms/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "pyviz-comms";
-  version = "3.0.4";
+  version = "3.0.6";
   pyproject = true;
 
   src = fetchPypi {
     pname = "pyviz_comms";
     inherit version;
-    hash = "sha256-1w4XVV9yYsSISmt7ycoZy4FlB6AyozTZy0EbRUbK/0w=";
+    hash = "sha256-c9ZrYgOQ2XlZssTYosB3jUH+IFgb5HF/AeRrj66MVpU=";
   };
 
   postPatch = ''
