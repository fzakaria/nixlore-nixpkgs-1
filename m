From: "Jean-Baptiste Giraudeau" <jb@giraudeau.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gancio: 1.19.4 -> 1.19.5
Date: Thu, 17 Oct 2024 11:04:50 +0000
Message-ID: <349262.patch.3dd216582a68@nixpkgs.nixlore.dev>
In-Reply-To: <349262@nixpkgs.nixlore.dev>
References: <349262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349262/commits/3dd216582a68aaf70c168887f1ce9e4c89106826
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gancio/package.json | 2 +-
 pkgs/by-name/ga/gancio/package.nix  | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/gancio/package.json b/pkgs/by-name/ga/gancio/package.json
index fcc48351ed9e..1c0929b5f3b6 100644
--- a/pkgs/by-name/ga/gancio/package.json
+++ b/pkgs/by-name/ga/gancio/package.json
@@ -1,6 +1,6 @@
 {
   "name": "gancio",
-  "version": "1.19.4",
+  "version": "1.19.5",
   "description": "A shared agenda for local communities",
   "author": "lesion",
   "scripts": {
diff --git a/pkgs/by-name/ga/gancio/package.nix b/pkgs/by-name/ga/gancio/package.nix
index d0b4dfff9f19..e874613e952d 100644
--- a/pkgs/by-name/ga/gancio/package.nix
+++ b/pkgs/by-name/ga/gancio/package.nix
@@ -12,14 +12,14 @@
 }:
 mkYarnPackage rec {
   inherit (nodePackages) nodejs;
-  version = "1.19.4";
+  version = "1.19.5";
 
   src = fetchFromGitLab {
     domain = "framagit.org";
     owner = "les";
     repo = "gancio";
     rev = "v${version}";
-    hash = "sha256-x8s7eBVmHCY3kAjHjACotCncvZq6OBiLPJGF6hvfawE=";
+    hash = "sha256-qezPGcO7ihhzn/7TOkDEm10IFFJSIarApPAnTVJPNY0=";
   };
 
   offlineCache = fetchYarnDeps {
