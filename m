From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.httpx-oauth: 0.15.1 -> 0.16.0
Date: Sat, 14 Dec 2024 19:39:23 +0000
Message-ID: <365236.patch.c8a9b0f7d6c2@nixpkgs.nixlore.dev>
In-Reply-To: <365236@nixpkgs.nixlore.dev>
References: <365236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365236/commits/c8a9b0f7d6c296445b808d8a7ac1ac3116992b02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httpx-oauth/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/httpx-oauth/default.nix b/pkgs/development/python-modules/httpx-oauth/default.nix
index 1be59926112d..affd324967bc 100644
--- a/pkgs/development/python-modules/httpx-oauth/default.nix
+++ b/pkgs/development/python-modules/httpx-oauth/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "httpx-oauth";
-  version = "0.15.1";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "frankie567";
     repo = "httpx-oauth";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-f3X3kSw7elTScCA3bNggwXyyHORre6Xzup/D0kgn4DQ=";
+    tag = "v${version}";
+    hash = "sha256-KM+GaBC3jOhMsTVdUixsEjm47j28qeFmFKbI7fnVSG4=";
   };
 
   build-system = [
