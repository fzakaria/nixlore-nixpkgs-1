From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] outguess: nixfmt
Date: Thu, 17 Oct 2024 22:30:03 +0000
Message-ID: <349412.patch.be92ca8a81c2@nixpkgs.nixlore.dev>
In-Reply-To: <349412@nixpkgs.nixlore.dev>
References: <349412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349412/commits/be92ca8a81c2f70ce8332c279465e2de5e7a55d4
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ou/outguess/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ou/outguess/package.nix b/pkgs/by-name/ou/outguess/package.nix
index 1a4bbb44035a..d84dd6532a3d 100644
--- a/pkgs/by-name/ou/outguess/package.nix
+++ b/pkgs/by-name/ou/outguess/package.nix
@@ -1,7 +1,8 @@
-{ fetchFromGitHub
-, stdenv
-, lib
-, autoreconfHook
+{
+  fetchFromGitHub,
+  stdenv,
+  lib,
+  autoreconfHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
