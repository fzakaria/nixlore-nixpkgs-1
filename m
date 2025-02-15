From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.strawberry-django: 0.55.0 -> 0.55.2
Date: Sat, 15 Feb 2025 13:39:21 +0000
Message-ID: <382312.patch.54a769594ba3@nixpkgs.nixlore.dev>
In-Reply-To: <382312@nixpkgs.nixlore.dev>
References: <382312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382312/commits/54a769594ba3d191f9d63e3f0d3d2cd5b40fbc34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/strawberry-django/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/strawberry-django/default.nix b/pkgs/development/python-modules/strawberry-django/default.nix
index d5a74275fc56..41462711f736 100644
--- a/pkgs/development/python-modules/strawberry-django/default.nix
+++ b/pkgs/development/python-modules/strawberry-django/default.nix
@@ -33,14 +33,14 @@
 
 buildPythonPackage rec {
   pname = "strawberry-django";
-  version = "0.55.0";
+  version = "0.55.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strawberry-graphql";
     repo = "strawberry-django";
     tag = "v${version}";
-    hash = "sha256-Em6GEYSdVEFkoVa+qI+xN369FOLH9hpEXeMKn9xUCac=";
+    hash = "sha256-ZoZryOHTD7o8btoyQrk3SAAkw8CgIOwmybijbf5/SrQ=";
   };
 
   build-system = [
