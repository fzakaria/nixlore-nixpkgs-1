From: "Alessandro Barenghi" <alessandro.barenghi@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passky-desktop: bump electron version 29 -> 31
Date: Sat, 07 Sep 2024 19:11:00 +0000
Message-ID: <340353.patch.5f4bd175341c@nixpkgs.nixlore.dev>
In-Reply-To: <340353@nixpkgs.nixlore.dev>
References: <340353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340353/commits/5f4bd175341c8fc1e9eeb88d2fd1157a7f196239
X-GitHub-Login: akkesm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/passky-desktop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/passky-desktop/default.nix b/pkgs/applications/misc/passky-desktop/default.nix
index b668ba94bfaf..be9610cf993d 100644
--- a/pkgs/applications/misc/passky-desktop/default.nix
+++ b/pkgs/applications/misc/passky-desktop/default.nix
@@ -1,14 +1,14 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, electron_29
+, electron_31
 , makeWrapper
 , makeDesktopItem
 , copyDesktopItems
 }:
 
 let
-  electron = electron_29;
+  electron = electron_31;
 in
 stdenv.mkDerivation rec {
   pname = "passky-desktop";
