From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wivrn: remove unused libdwg dependency
Date: Sat, 28 Dec 2024 16:43:48 +0000
Message-ID: <368858.patch.33952e2d6587@nixpkgs.nixlore.dev>
In-Reply-To: <368858@nixpkgs.nixlore.dev>
References: <368858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368858/commits/33952e2d6587a06fc5afe4244414a322e7354310
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wivrn/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
index 452d14a3082a..a4cb0a83fe9a 100644
--- a/pkgs/by-name/wi/wivrn/package.nix
+++ b/pkgs/by-name/wi/wivrn/package.nix
@@ -36,7 +36,6 @@
   libXrandr,
   libbsd,
   libdrm,
-  libdwg,
   libjpeg,
   libmd,
   libnotify,
@@ -153,7 +152,6 @@ stdenv.mkDerivation (finalAttrs: {
       hidapi
       libbsd
       libdrm
-      libdwg
       libGL
       libjpeg
       libmd
