From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] plasmusic-toolbar: nixfmt
Date: Thu, 17 Oct 2024 22:53:53 +0000
Message-ID: <349420.patch.9fd7aa088cd8@nixpkgs.nixlore.dev>
In-Reply-To: <349420@nixpkgs.nixlore.dev>
References: <349420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349420/commits/9fd7aa088cd8097538cc05f80c43da79b7d361a5
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plasmusic-toolbar/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pl/plasmusic-toolbar/package.nix b/pkgs/by-name/pl/plasmusic-toolbar/package.nix
index 28c991a76376..148d86a95aca 100644
--- a/pkgs/by-name/pl/plasmusic-toolbar/package.nix
+++ b/pkgs/by-name/pl/plasmusic-toolbar/package.nix
@@ -1,8 +1,9 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, kdePackages
-, nix-update-script
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kdePackages,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "plasmusic-toolbar";
