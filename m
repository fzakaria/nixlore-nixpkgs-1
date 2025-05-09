From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-pre-gyp: 2.0.0 -> 2.0.1
Date: Fri, 09 May 2025 19:32:09 +0000
Message-ID: <405695.patch.a6159a44c2ce@nixpkgs.nixlore.dev>
In-Reply-To: <405695@nixpkgs.nixlore.dev>
References: <405695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405695/commits/a6159a44c2ce87db936e31ee5fd5f8411ede3276
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/node-pre-gyp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/node-pre-gyp/package.nix b/pkgs/by-name/no/node-pre-gyp/package.nix
index 3e570fa323de..b0f6a990dea4 100644
--- a/pkgs/by-name/no/node-pre-gyp/package.nix
+++ b/pkgs/by-name/no/node-pre-gyp/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "node-pre-gyp";
-  version = "2.0.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "mapbox";
     repo = "node-pre-gyp";
     tag = "v${version}";
-    hash = "sha256-i7iBy+X9zBKrrbIwVa61y9cbmHJmqeacXrZk+XGRok8=";
+    hash = "sha256-9MADe6oY28MBAdQsu/ddVveZYwD4xeVNKUffhcvK+Q0=";
   };
 
-  npmDepsHash = "sha256-0Xa5bByTskrQ8v2O1FUxtQzRb1ZEV0TvUhe8hh05QHI=";
+  npmDepsHash = "sha256-yNu66HlkOVsYv60saTf7M4QuN9B2euYFu5WB7UAwhUw=";
 
   dontNpmBuild = true;
 
