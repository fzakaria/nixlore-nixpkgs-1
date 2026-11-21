From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soloist: 1.3.10 -> 2.0.0
Date: Sat, 21 Nov 2026 18:49:20 +0000
Message-ID: <591414.patch.b42249794159@nixpkgs.nixlore.dev>
In-Reply-To: <591414@nixpkgs.nixlore.dev>
References: <591414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591414/commits/b42249794159055850c4c9c6f88598816b7b2ae5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soloist/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/so/soloist/package.nix b/pkgs/by-name/so/soloist/package.nix
index 777ebed727d4..a73d9e03e0db 100644
--- a/pkgs/by-name/so/soloist/package.nix
+++ b/pkgs/by-name/so/soloist/package.nix
@@ -15,18 +15,18 @@ let
   # Machine snapshots; update.sh mints fresh ones on update.
   sources = {
     x86_64-linux = fetchurl {
-      url = "https://web.archive.org/web/20261028155813id_/https://soloist-builds.spotifycdn.com/soloist_release_x86_64.tar.gz";
-      hash = "sha256-aphaWtAfIGQNfrmbjZD8NcPiiPireQ9molDhX9JtuyQ=";
+      url = "https://web.archive.org/web/20261212130017id_/https://soloist-builds.spotifycdn.com/soloist_release_x86_64.tar.gz";
+      hash = "sha256-2O803upjlRRm9pVSHU8JAwKzTur2rcM50kIAU9vmAH8=";
     };
     aarch64-linux = fetchurl {
-      url = "https://web.archive.org/web/20261030080148id_/https://soloist-builds.spotifycdn.com/soloist_release_arm64.tar.gz";
-      hash = "sha256-tI89QyRZJVVgn5s9OR/rYcA7vp9kg9ItXd+9Zq7JIu4=";
+      url = "https://web.archive.org/web/20261212130044id_/https://soloist-builds.spotifycdn.com/soloist_release_arm64.tar.gz";
+      hash = "sha256-eKUM+1u02+PMBT+rvQzvTb3McUbcPrnNoE36Hep6GSE=";
     };
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "soloist";
-  version = "1.3.10";
+  version = "2.0.0";
 
   strictDeps = true;
   __structuredAttrs = true;
