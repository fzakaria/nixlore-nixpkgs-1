From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openrw: remove unneeded sfml dependency
Date: Sat, 15 Mar 2025 13:47:08 +0000
Message-ID: <390133.patch.efb7620824a0@nixpkgs.nixlore.dev>
In-Reply-To: <390133@nixpkgs.nixlore.dev>
References: <390133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390133/commits/efb7620824a08e01063823eacd6019c756a42979
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrw/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/op/openrw/package.nix b/pkgs/by-name/op/openrw/package.nix
index 375c3f1e3be9..c169f5c76e03 100644
--- a/pkgs/by-name/op/openrw/package.nix
+++ b/pkgs/by-name/op/openrw/package.nix
@@ -17,7 +17,6 @@
   libGLU,
   libmad,
   openal,
-  sfml,
 
   unstableGitUpdater,
 }:
@@ -54,7 +53,6 @@ stdenv.mkDerivation {
     libGLU
     libmad
     openal
-    sfml
   ];
 
   passthru = {
