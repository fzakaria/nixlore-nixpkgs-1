From: "Daniel Ziltener" <dziltener@lyrion.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Pharo: version update to 10.3.1
Date: Tue, 17 Sep 2024 11:54:28 +0000
Message-ID: <342517.patch.feb971fcc228@nixpkgs.nixlore.dev>
In-Reply-To: <342517@nixpkgs.nixlore.dev>
References: <342517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342517/commits/feb971fcc228c7b2674a1e2350a5c9fcb9dc771b
X-GitHub-Login: zilti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/pharo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ph/pharo/package.nix b/pkgs/by-name/ph/pharo/package.nix
index 5831cebc911e..8e6d7bf31127 100644
--- a/pkgs/by-name/ph/pharo/package.nix
+++ b/pkgs/by-name/ph/pharo/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pharo";
-  version = "10.0.9-de76067";
+  version = "10.3.1-6cdb1e5";
 
   src = fetchzip {
     # It is necessary to download from there instead of from the repository because that archive
     # also contains artifacts necessary for the bootstrapping.
     url = "https://files.pharo.org/vm/pharo-spur64-headless/Linux-x86_64/source/PharoVM-${finalAttrs.version}-Linux-x86_64-c-src.zip";
-    hash = "sha256-INeQGYCxBu7DvFmlDRXO0K2nhxcd9K9Xwp55iNdlvhk=";
+    hash = "sha256-Oskbo0ZMh2Wr8uY9BjA54AhFVDEuzs4AN8cpO02gdfY=";
   };
 
   strictDeps = true;
