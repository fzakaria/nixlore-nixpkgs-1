From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-auth-oauthlib: 1.2.1 -> 1.2.2
Date: Tue, 06 May 2025 14:53:11 +0000
Message-ID: <404661.patch.138fce2c617a@nixpkgs.nixlore.dev>
In-Reply-To: <404661@nixpkgs.nixlore.dev>
References: <404661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404661/commits/138fce2c617a9b1af84374468d1128d63db9d1c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-auth-oauthlib/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-auth-oauthlib/default.nix b/pkgs/development/python-modules/google-auth-oauthlib/default.nix
index e70ffa46a06d..7239c8676d7f 100644
--- a/pkgs/development/python-modules/google-auth-oauthlib/default.nix
+++ b/pkgs/development/python-modules/google-auth-oauthlib/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage rec {
   pname = "google-auth-oauthlib";
-  version = "1.2.1";
+  version = "1.2.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_auth_oauthlib";
     inherit version;
-    hash = "sha256-r9DK0JKi6qU82OgphVfW3hA0xstKdAUAtTV7ZIr5cmM=";
+    hash = "sha256-EQRvuNM0iyljAt2Tms6K8KckBC6AKcG4cth/q8n0FoQ=";
   };
 
   build-system = [ setuptools ];
