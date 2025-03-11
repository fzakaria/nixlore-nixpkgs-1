From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpm-ostree: upgrade pcre to pcre2
Date: Tue, 11 Mar 2025 21:15:13 +0000
Message-ID: <389094.patch.d766ff4ccfe7@nixpkgs.nixlore.dev>
In-Reply-To: <389094@nixpkgs.nixlore.dev>
References: <389094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389094/commits/d766ff4ccfe7de0690da9aa6a711ed214dbe2856
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpm-ostree/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rp/rpm-ostree/package.nix b/pkgs/by-name/rp/rpm-ostree/package.nix
index 63b14942e5de..592c12c19dc8 100644
--- a/pkgs/by-name/rp/rpm-ostree/package.nix
+++ b/pkgs/by-name/rp/rpm-ostree/package.nix
@@ -29,7 +29,7 @@
   librepo,
   polkit,
   bubblewrap,
-  pcre,
+  pcre2,
   check,
   python3,
   json_c,
@@ -88,7 +88,7 @@ stdenv.mkDerivation rec {
     libarchive
     libsolv
     librepo
-    pcre
+    pcre2
     check
 
     # libdnf # vendored unstable branch
