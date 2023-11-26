From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] mmdebstrap: use stdenvNoCC
Date: Sun, 26 Nov 2023 10:24:20 +0000
Message-ID: <270095.patch.3638ee99252a@nixpkgs.nixlore.dev>
In-Reply-To: <270095@nixpkgs.nixlore.dev>
References: <270095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270095/commits/3638ee99252a19b29f0c4ce196bb8e62cc22435f
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmdebstrap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mm/mmdebstrap/package.nix b/pkgs/by-name/mm/mmdebstrap/package.nix
index bda4d9290d34..3aff09371702 100644
--- a/pkgs/by-name/mm/mmdebstrap/package.nix
+++ b/pkgs/by-name/mm/mmdebstrap/package.nix
@@ -1,5 +1,5 @@
 { lib
-, stdenv
+, stdenvNoCC
 , fetchFromGitea
 
 , glibc
@@ -23,7 +23,7 @@
 , mmdebstrap
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mmdebstrap";
   version = "1.4.0";
 
