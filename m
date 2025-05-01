From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kstars: fix eval
Date: Thu, 01 May 2025 19:47:25 +0000
Message-ID: <403416.patch.8f90d0785044@nixpkgs.nixlore.dev>
In-Reply-To: <403416@nixpkgs.nixlore.dev>
References: <403416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403416/commits/8f90d078504435b5369d9dca3bf76e08866ee0a2
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ks/kstars/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ks/kstars/package.nix b/pkgs/by-name/ks/kstars/package.nix
index 840ac2ccdc02..57f39ef79967 100644
--- a/pkgs/by-name/ks/kstars/package.nix
+++ b/pkgs/by-name/ks/kstars/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   cfitsio,
   cmake,
   curl,
