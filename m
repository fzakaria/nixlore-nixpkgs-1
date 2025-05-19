From: "Brian McGillion" <bmg.avoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sticky-notes: 0.2.6 -> 0.2.7
Date: Mon, 19 May 2025 20:55:31 +0000
Message-ID: <408863.patch.50e53b391c4c@nixpkgs.nixlore.dev>
In-Reply-To: <408863@nixpkgs.nixlore.dev>
References: <408863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408863/commits/50e53b391c4cc350e9eb658c5cd76c5bbd9bbd97
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes and issue where the application segfaults on launch.

https://github.com/vixalien/sticky/releases/tag/v0.2.7

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
(cherry picked from commit 628013b47c1464a09362f476e4cfd252d15e4c57)
---
 pkgs/by-name/st/sticky-notes/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/sticky-notes/package.nix b/pkgs/by-name/st/sticky-notes/package.nix
index 76c32999eae7..5e01d7f0f9f8 100644
--- a/pkgs/by-name/st/sticky-notes/package.nix
+++ b/pkgs/by-name/st/sticky-notes/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation rec {
   pname = "sticky-notes";
-  version = "0.2.6";
+  version = "0.2.7";
 
   src = fetchFromGitHub {
     owner = "vixalien";
     repo = "sticky";
     rev = "v${version}";
-    hash = "sha256-keSxUTil4/QO8Wn4p6LB7oERxXHKD83qIRPZ93ZygWE=";
+    hash = "sha256-82Yxw8NSw82rxhuAgsdN2lCiQ/hli4tQiU6jCgGyp4U=";
     fetchSubmodules = true;
   };
 
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = src + "/yarn.lock";
-    hash = "sha256-GThcufSAr/VYL9AWFOBY2FDXQZGY5L7TbBdadPh7CAc=";
+    hash = "sha256-NDGuG2rXJH0bHsD7yQMY6HAZDkMq0j63SYVz8+X3fPQ=";
   };
 
   preConfigure = ''
