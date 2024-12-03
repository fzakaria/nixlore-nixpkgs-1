From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xen-guest-agent: remove unused clang from build closure
Date: Tue, 03 Dec 2024 23:49:16 +0000
Message-ID: <361601.patch.dddc01dd367a@nixpkgs.nixlore.dev>
In-Reply-To: <361601@nixpkgs.nixlore.dev>
References: <361601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361601/commits/dddc01dd367a87c826d5237c76e6f10548476428
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 414c15d91075126daf52a072bce6f75995c2796f)
---
 pkgs/by-name/xe/xen-guest-agent/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/xe/xen-guest-agent/package.nix b/pkgs/by-name/xe/xen-guest-agent/package.nix
index 09c42e570911..07226a396fb8 100644
--- a/pkgs/by-name/xe/xen-guest-agent/package.nix
+++ b/pkgs/by-name/xe/xen-guest-agent/package.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitLab,
   rustPlatform,
-  llvmPackages,
   pkg-config,
   xen,
 }:
@@ -21,7 +20,6 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
-    llvmPackages.clang
     pkg-config
   ];
 
