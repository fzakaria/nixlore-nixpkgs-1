From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mchprs: remove unused clang from build closure
Date: Tue, 03 Dec 2024 02:23:48 +0000
Message-ID: <361298.patch.c3e0876a96cc@nixpkgs.nixlore.dev>
In-Reply-To: <361298@nixpkgs.nixlore.dev>
References: <361298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361298/commits/c3e0876a96cc4267ac4f4145aa82073f7e1fa83d
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mchprs/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/mc/mchprs/package.nix b/pkgs/by-name/mc/mchprs/package.nix
index 88d09149c6de..df27432843f3 100644
--- a/pkgs/by-name/mc/mchprs/package.nix
+++ b/pkgs/by-name/mc/mchprs/package.nix
@@ -7,7 +7,6 @@
   sqlite,
   zlib,
   stdenv,
-  clang,
   darwin,
 }:
 
@@ -31,7 +30,6 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [
     pkg-config
-    clang
     rustPlatform.bindgenHook
   ];
 
