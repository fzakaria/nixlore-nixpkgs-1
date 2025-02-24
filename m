From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chore: remove unused fetchpatch import in kvazaar
Date: Mon, 24 Feb 2025 22:03:20 +0000
Message-ID: <384871.patch.0afd0c97f336@nixpkgs.nixlore.dev>
In-Reply-To: <384871@nixpkgs.nixlore.dev>
References: <384871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384871/commits/0afd0c97f336dad4c70435bb479734968cd4bf27
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kv/kvazaar/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/kv/kvazaar/package.nix b/pkgs/by-name/kv/kvazaar/package.nix
index 519c5f81d773..dae5ad8d19cf 100644
--- a/pkgs/by-name/kv/kvazaar/package.nix
+++ b/pkgs/by-name/kv/kvazaar/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  fetchpatch,
   fetchFromGitHub,
   gitUpdater,
   testers,
