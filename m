From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: remove 48cf
Date: Wed, 26 Feb 2025 18:40:32 +0000
Message-ID: <385342.patch.41e5b49c204d@nixpkgs.nixlore.dev>
In-Reply-To: <385342@nixpkgs.nixlore.dev>
References: <385342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385342/commits/41e5b49c204d37e1b5b2653ef274fde6352dbe1d
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    | 6 ------
 pkgs/by-name/li/limine/package.nix | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 396133bf4161..ff7b3d8b9beb 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -242,12 +242,6 @@
     name = "Kenzie";
     keys = [ { fingerprint = "D292 365E 3C46 A5AA 75EE  B30B 78DB 7EDE 3540 794B"; } ];
   };
-  _48cf = {
-    name = "czapek";
-    email = "czapek1337@gmail.com";
-    github = "48cf";
-    githubId = 32851089;
-  };
   _4ever2 = {
     email = "eske@cs.au.dk";
     github = "4ever2";
diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index d46083c1d431..1b94f1f8ae23 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -109,7 +109,6 @@ stdenv.mkDerivation {
       licenses.zlib # tinf
     ];
     maintainers = [
-      maintainers._48cf
       maintainers.phip1611
       maintainers.sanana
       maintainers.surfaceflinger
