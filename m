From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kikit: 1.7.0 -> 1.7.1
Date: Tue, 25 Feb 2025 14:48:11 +0000
Message-ID: <385032.patch.5a38145a071a@nixpkgs.nixlore.dev>
In-Reply-To: <385032@nixpkgs.nixlore.dev>
References: <385032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385032/commits/5a38145a071a8e9503b0de953e6ca65a6c49b24f
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a side effect, this fixes an incorrect hash that presumably came from
upstream force pushing a git tag.
---
 pkgs/by-name/ki/kikit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kikit/default.nix b/pkgs/by-name/ki/kikit/default.nix
index d299f8614123..230130214709 100644
--- a/pkgs/by-name/ki/kikit/default.nix
+++ b/pkgs/by-name/ki/kikit/default.nix
@@ -25,7 +25,7 @@ let
 in
 buildPythonApplication rec {
   pname = "kikit";
-  version = "1.7.0";
+  version = "1.7.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -34,7 +34,7 @@ buildPythonApplication rec {
     owner = "yaqwsx";
     repo = "KiKit";
     tag = "v${version}";
-    hash = "sha256-b4I+RvxjCAcHam/uhvUQZrnET9QWeBlhobLeXkMcdRA=";
+    hash = "sha256-GG0OXPoTy219QefQ7GwMen4u66lPob5DI8lU9sqwaRQ=";
   };
 
   propagatedBuildInputs = [
