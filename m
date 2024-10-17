From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] junest: 7.4.9 -> 7.4.10
Date: Thu, 17 Oct 2024 21:37:21 +0000
Message-ID: <349388.patch.ad3e6628a026@nixpkgs.nixlore.dev>
In-Reply-To: <349388@nixpkgs.nixlore.dev>
References: <349388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349388/commits/ad3e6628a0268047e3d0d414f199a119be3fe91c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/junest/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ju/junest/package.nix b/pkgs/by-name/ju/junest/package.nix
index 2890f345964b..10f59b82adf6 100644
--- a/pkgs/by-name/ju/junest/package.nix
+++ b/pkgs/by-name/ju/junest/package.nix
@@ -2,13 +2,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "junest";
-  version = "7.4.9";
+  version = "7.4.10";
 
   src = fetchFromGitHub {
     owner = "fsquillace";
     repo = "junest";
     rev = "refs/tags/${version}";
-    hash = "sha256-iPZN4zPHRsOh5GjRUbeEQj7BYO2Ng93mNn8TvxpDN3Q=";
+    hash = "sha256-Dq4EqmeFI1TEbnc4kQwgqe71eJJpzWm2ywt1y6fD8z4=";
   };
 
   dontBuild = true;
