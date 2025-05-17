From: "alyaeanyx" <alyaeanyx@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] salmon: add missing dependency
Date: Sat, 17 May 2025 18:13:42 +0000
Message-ID: <408082.patch.1f0aee989822@nixpkgs.nixlore.dev>
In-Reply-To: <408082@nixpkgs.nixlore.dev>
References: <408082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408082/commits/1f0aee9898220318fe2d43e68987e20dee622358
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 21e92ded996c8554811058ae6a06bdede3f6dc70)
---
 pkgs/by-name/sa/salmon/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sa/salmon/package.nix b/pkgs/by-name/sa/salmon/package.nix
index 4e46c4e2dc05..fbe980cbdb6f 100644
--- a/pkgs/by-name/sa/salmon/package.nix
+++ b/pkgs/by-name/sa/salmon/package.nix
@@ -7,6 +7,7 @@
   cmake,
   curl,
   fetchFromGitHub,
+  icu,
   jemalloc,
   libgff,
   libiconv,
@@ -50,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     bzip2
     cereal_1_3_2
     curl
+    icu
     jemalloc
     libgff
     libstaden-read
