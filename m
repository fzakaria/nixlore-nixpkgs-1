From: "holagus" <agustin.catellani@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pmccabe: format with nixfmt
Date: Mon, 03 Feb 2025 01:18:31 +0000
Message-ID: <378989.patch.36933051a396@nixpkgs.nixlore.dev>
In-Reply-To: <378989@nixpkgs.nixlore.dev>
References: <378989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378989/commits/36933051a396f9e184bcb897478e1d2f86dc36a9
X-GitHub-Login: holaguz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pm/pmccabe/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/pm/pmccabe/package.nix b/pkgs/by-name/pm/pmccabe/package.nix
index 1b861d42901d..4c740db6e2aa 100644
--- a/pkgs/by-name/pm/pmccabe/package.nix
+++ b/pkgs/by-name/pm/pmccabe/package.nix
@@ -13,9 +13,7 @@ stdenv.mkDerivation rec {
     sha256 = "0a3h1b9fb87c82d5fbql5lc4gp338pa5s9i66dhw7zk8jdygx474";
   };
 
-  patches = [
-    ./getopt_on_darwin.patch
-  ];
+  patches = [ ./getopt_on_darwin.patch ];
 
   # GCC 14 made implicit function declarations an error. With this switch we turn them
   # back into a warning.
@@ -54,4 +52,3 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
   };
 }
-
