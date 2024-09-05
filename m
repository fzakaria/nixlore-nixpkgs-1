From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] jujutsu: remove `gzip` dependency
Date: Thu, 05 Sep 2024 03:25:09 +0000
Message-ID: <339702.patch.099dad2daf9c@nixpkgs.nixlore.dev>
In-Reply-To: <339702@nixpkgs.nixlore.dev>
References: <339702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339702/commits/099dad2daf9c3d834726a45742b858af2db18579
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not seem to be required any more.
---
 pkgs/by-name/ju/jujutsu/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
index f6afd5ee9661..f20ace1e7a7e 100644
--- a/pkgs/by-name/ju/jujutsu/package.nix
+++ b/pkgs/by-name/ju/jujutsu/package.nix
@@ -7,7 +7,6 @@
   pkg-config,
   libiconv,
   openssl,
-  gzip,
   libssh2,
   libgit2,
   zstd,
@@ -41,7 +40,6 @@ rustPlatform.buildRustPackage {
   useNextest = false; # nextest is the upstream integration framework, but is problematic for test skipping
 
   nativeBuildInputs = [
-    gzip
     installShellFiles
     pkg-config
   ];
