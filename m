From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsync: remove myself from maintainers
Date: Wed, 15 Jan 2025 18:32:39 +0000
Message-ID: <374120.patch.c2d9fe3873d8@nixpkgs.nixlore.dev>
In-Reply-To: <374120@nixpkgs.nixlore.dev>
References: <374120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374120/commits/c2d9fe3873d877d1ff27559f730d45629fdd55de
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rsync should be abandoned.
---
 pkgs/applications/networking/sync/rsync/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
index fbea88a2e2e3..63fe65f69b73 100644
--- a/pkgs/applications/networking/sync/rsync/default.nix
+++ b/pkgs/applications/networking/sync/rsync/default.nix
@@ -82,7 +82,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Plus;
     mainProgram = "rsync";
     maintainers = with lib.maintainers; [
-      ehmry
       kampfschlaefer
       ivan
     ];
