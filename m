From: "Marin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] remove unused stdenvNoCC
Date: Wed, 07 May 2025 15:52:32 +0000
Message-ID: <404962.patch.0e46ad622258@nixpkgs.nixlore.dev>
In-Reply-To: <404962@nixpkgs.nixlore.dev>
References: <404962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404962/commits/0e46ad622258a71b18370bf2f094a5e40be598f5
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fugi <me@fugi.dev>
---
 pkgs/by-name/li/linkding/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/li/linkding/package.nix b/pkgs/by-name/li/linkding/package.nix
index 81a25145a6bb..3b0ae7e43892 100644
--- a/pkgs/by-name/li/linkding/package.nix
+++ b/pkgs/by-name/li/linkding/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenvNoCC,
   fetchFromGitHub,
   fetchNpmDeps,
   nix-update-script,
