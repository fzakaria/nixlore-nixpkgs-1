From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tarsnap: 1.0.40 -> 1.0.41
Date: Fri, 28 Mar 2025 22:26:01 +0000
Message-ID: <394128.patch.4ab9a71b3f6c@nixpkgs.nixlore.dev>
In-Reply-To: <394128@nixpkgs.nixlore.dev>
References: <394128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394128/commits/4ab9a71b3f6cc4b17d43f4f337febc015e5b3423
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.daemonology.net/blog/2025-03-21-Chunking-attacks-on-Tarsnap.html

https://github.com/Tarsnap/tarsnap/blob/1.0.41/NEWS.md
(cherry picked from commit 13eec7433827007ac5b2dd8db55b632ad8d6f2ff)
---
 pkgs/by-name/ta/tarsnap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tarsnap/package.nix b/pkgs/by-name/ta/tarsnap/package.nix
index ddc121ad7ed9..d15265da4d96 100644
--- a/pkgs/by-name/ta/tarsnap/package.nix
+++ b/pkgs/by-name/ta/tarsnap/package.nix
@@ -16,11 +16,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "tarsnap";
-  version = "1.0.40";
+  version = "1.0.41";
 
   src = fetchurl {
     url = "https://www.tarsnap.com/download/tarsnap-autoconf-${version}.tgz";
-    sha256 = "1mbzq81l4my5wdhyxyma04sblr43m8p7ryycbpi6n78w1hwfbjmw";
+    hash = "sha256-vr2+Hm6RIzdVvrQu8LStvv2Vc0VSWPAJ+zMVVseZs9A=";
   };
 
   preConfigure = ''
