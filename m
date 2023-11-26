From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] debian-archive-keyring: use stdenvNoCC
Date: Sun, 26 Nov 2023 10:24:21 +0000
Message-ID: <270095.patch.2af4ef33c621@nixpkgs.nixlore.dev>
In-Reply-To: <270095@nixpkgs.nixlore.dev>
References: <270095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270095/commits/2af4ef33c621440d1b45484abaf98ee09e82d9a2
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/debian-archive-keyring/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/debian-archive-keyring/package.nix b/pkgs/by-name/de/debian-archive-keyring/package.nix
index 5604d538951c..f7d4936cbbac 100644
--- a/pkgs/by-name/de/debian-archive-keyring/package.nix
+++ b/pkgs/by-name/de/debian-archive-keyring/package.nix
@@ -1,12 +1,12 @@
 { lib
-, stdenv
+, stdenvNoCC
 , fetchFromGitLab
 , gnupg
 , jetring
 , debian-archive-keyring
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "debian-archive-keyring";
   version = "2023.4";
 
