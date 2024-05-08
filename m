From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.aiomcache: 0.8.1 -> 0.8.2
Date: Wed, 08 May 2024 08:54:52 +0000
Message-ID: <310049.patch.84e7c77c2a31@nixpkgs.nixlore.dev>
In-Reply-To: <310049@nixpkgs.nixlore.dev>
References: <310049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310049/commits/84e7c77c2a31a19fe5a34a8a38a01989363ee868
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/aio-libs/aiomcache/blob/v0.8.2/CHANGES.rst
---
 pkgs/development/python-modules/aiomcache/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiomcache/default.nix b/pkgs/development/python-modules/aiomcache/default.nix
index d7315a0cd5e9..c5349ce13fc2 100644
--- a/pkgs/development/python-modules/aiomcache/default.nix
+++ b/pkgs/development/python-modules/aiomcache/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "aiomcache";
-  version = "0.8.1";
+  version = "0.8.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "aiomcache";
     rev = "v${version}";
-    hash = "sha256-oRMN1seEjFSsq4wjkIXHM7Osq8y/5WFExGCEr6eM9vc=";
+    hash = "sha256-+rlKHDop0kNxJ0HoXROs/oyI4zE3MDyxXXhWZtVDMj4=";
   };
 
   build-system = [
