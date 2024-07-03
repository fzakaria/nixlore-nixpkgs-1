From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sigi: 3.6.4 -> 3.7.0
Date: Wed, 03 Jul 2024 06:43:43 +0000
Message-ID: <324243.patch.4cd1ef8cbfd4@nixpkgs.nixlore.dev>
In-Reply-To: <324243@nixpkgs.nixlore.dev>
References: <324243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324243/commits/4cd1ef8cbfd4d7f0008cd9997f65e7cd7f92befd
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b9ee837974f63a5d81d933bbf9fc092fcb71657c)
---
 pkgs/by-name/si/sigi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sigi/package.nix b/pkgs/by-name/si/sigi/package.nix
index 2c23d52a40df..c93fea84b73a 100644
--- a/pkgs/by-name/si/sigi/package.nix
+++ b/pkgs/by-name/si/sigi/package.nix
@@ -2,14 +2,14 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "sigi";
-  version = "3.6.4";
+  version = "3.7.0";
 
   src = fetchCrate {
     inherit pname version;
-    hash = "sha256-hw4dLQlIftbQfUK9+MT29jPPaeOPVLfkR6nqxJkn+t0=";
+    hash = "sha256-rDVuI+sY7yG9Tni5/klnWM1KHg7iZuPQXFnLz96B0L4=";
   };
 
-  cargoHash = "sha256-WS+75LeXBuw6P1PZpygVrWbEHOuQCCzM9hsmkLwHsIg=";
+  cargoHash = "sha256-QqAcK75BDIWlYggkZkokZ/C1SxCFviZ0t+h1q+dM8I4=";
   nativeBuildInputs = [ installShellFiles ];
 
   # In case anything goes wrong.
