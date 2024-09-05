From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] jujutsu: reorder arguments
Date: Thu, 05 Sep 2024 03:25:11 +0000
Message-ID: <339702.patch.279e27754f47@nixpkgs.nixlore.dev>
In-Reply-To: <339702@nixpkgs.nixlore.dev>
References: <339702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339702/commits/279e27754f473b8d724b505ddf9ffa954b6c366f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jujutsu/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
index bf1c103c7e1c..6cb23e14f13a 100644
--- a/pkgs/by-name/ju/jujutsu/package.nix
+++ b/pkgs/by-name/ju/jujutsu/package.nix
@@ -1,16 +1,16 @@
 {
-  stdenv,
   lib,
-  fetchFromGitHub,
+  stdenv,
   rustPlatform,
-  darwin,
+  fetchFromGitHub,
+  installShellFiles,
   pkg-config,
-  libiconv,
-  openssl,
-  libssh2,
-  libgit2,
   zstd,
-  installShellFiles,
+  libgit2,
+  libssh2,
+  openssl,
+  darwin,
+  libiconv,
   nix-update-script,
   testers,
   jujutsu,
