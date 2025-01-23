From: "Jessica Kay" <jesskay@psquid.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.brother-ql: 0.11.2 -> 0.11.3
Date: Thu, 23 Jan 2025 21:57:14 +0000
Message-ID: <376235.patch.169ccbd0df11@nixpkgs.nixlore.dev>
In-Reply-To: <376235@nixpkgs.nixlore.dev>
References: <376235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376235/commits/169ccbd0df11b5e877cf462d6103ece705e14c08
X-GitHub-Login: jesskay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/brother-ql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/brother-ql/default.nix b/pkgs/development/python-modules/brother-ql/default.nix
index ec12adaa7f28..b4fb8fcb14f4 100644
--- a/pkgs/development/python-modules/brother-ql/default.nix
+++ b/pkgs/development/python-modules/brother-ql/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage rec {
   pname = "brother-ql";
-  version = "0.11.2";
+  version = "0.11.3";
   pyproject = true;
 
   src = fetchPypi {
     pname = "brother_ql_next";
     inherit version;
-    hash = "sha256-3rTf+4W5KK7zSGIE3bBHXHE0hjyvpjB0IiEtbax6mkU=";
+    hash = "sha256-oNWCWowEfRx6UIZeA28BbgJ9X9Y2nye4/bnPvqkRwUQ=";
   };
 
   propagatedBuildInputs = [
