From: "dylan madisetti" <dylan@madisetti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marimo: 0.10.14 -> 0.11.2
Date: Mon, 10 Feb 2025 21:34:55 +0000
Message-ID: <381000.patch.cef2ebc514c4@nixpkgs.nixlore.dev>
In-Reply-To: <381000@nixpkgs.nixlore.dev>
References: <381000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381000/commits/cef2ebc514c41e95d403328ebcdafe03ef0fc618
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/marimo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
index 75dddd820fd5..8caf58e83281 100644
--- a/pkgs/development/python-modules/marimo/default.nix
+++ b/pkgs/development/python-modules/marimo/default.nix
@@ -33,13 +33,13 @@
 
 buildPythonPackage rec {
   pname = "marimo";
-  version = "0.10.14";
+  version = "0.11.2";
   pyproject = true;
 
   # The github archive does not include the static assets
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Af8KNgKBhgm2AwCrCrSRYWutarm4Z+ftdt0mFgApcsk=";
+    hash = "sha256-E6mEYTigSPgTC9pNfDpsIbOBagYOL5sc9CpYPMfNtfI=";
   };
 
   build-system = [ hatchling ];
