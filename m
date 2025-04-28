From: "Mica Semrick" <mica@silentumbrella.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darktable: libsoup_2_4 is needed for the maps module. Fixes #402543
Date: Mon, 28 Apr 2025 16:20:26 +0000
Message-ID: <402569.patch.66e3c4035b91@nixpkgs.nixlore.dev>
In-Reply-To: <402569@nixpkgs.nixlore.dev>
References: <402569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402569/commits/66e3c4035b91d78bdd66daf2e3e310c502a21388
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darktable/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index 03e4a14efc04..624db9884004 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -47,6 +47,7 @@
   libpng,
   librsvg,
   libsecret,
+  libsoup_2_4,
   libsysprof-capture,
   libthai,
   libtiff,
@@ -133,6 +134,7 @@ stdenv.mkDerivation rec {
       libpng
       librsvg
       libsecret
+      libsoup_2_4
       libsysprof-capture
       libthai
       libtiff
