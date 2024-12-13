From: "Riccardo Bertelli" <127663368+bicodrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnucash: add libsecret to support db password storage in keychain
Date: Fri, 13 Dec 2024 11:06:17 +0000
Message-ID: <364868.patch.aed10d7310a8@nixpkgs.nixlore.dev>
In-Reply-To: <364868@nixpkgs.nixlore.dev>
References: <364868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364868/commits/aed10d7310a8c220c203e6c74467a998c0fb1a5b
X-GitHub-Login: bicodrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnucash/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gn/gnucash/package.nix b/pkgs/by-name/gn/gnucash/package.nix
index 1fabe4ffbf04..9d28eadb71c1 100644
--- a/pkgs/by-name/gn/gnucash/package.nix
+++ b/pkgs/by-name/gn/gnucash/package.nix
@@ -17,6 +17,7 @@
   libdbi,
   libdbiDrivers,
   libofx,
+  libsecret,
   libxml2,
   libxslt,
   makeWrapper,
@@ -58,6 +59,7 @@ stdenv.mkDerivation rec {
       libdbi
       libdbiDrivers
       libofx
+      libsecret
       libxml2
       libxslt
       swig
