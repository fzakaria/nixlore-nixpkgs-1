From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.marimo: 0.12.2 -> 0.12.8
Date: Sun, 13 Apr 2025 13:56:34 +0000
Message-ID: <398373.patch.795c7e67366a@nixpkgs.nixlore.dev>
In-Reply-To: <398373@nixpkgs.nixlore.dev>
References: <398373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398373/commits/795c7e67366a5c083b1ef0a3155b5faa6649883f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/marimo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
index 40c8b266e840..cf4574110d03 100644
--- a/pkgs/development/python-modules/marimo/default.nix
+++ b/pkgs/development/python-modules/marimo/default.nix
@@ -33,13 +33,13 @@
 
 buildPythonPackage rec {
   pname = "marimo";
-  version = "0.12.2";
+  version = "0.12.8";
   pyproject = true;
 
   # The github archive does not include the static assets
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-FrOuujO0YUneQYQdnVKKzJIGqfcUoHDWpf28SJlAgOY=";
+    hash = "sha256-0tYnkkoyxzqUkfhOQ1jfjIO74NTTXTgRLzAgsb4yrvE=";
   };
 
   build-system = [ hatchling ];
