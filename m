From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kuro: unlock electron version
Date: Fri, 20 Sep 2024 23:01:10 +0000
Message-ID: <343380.patch.70f1b1bb77f5@nixpkgs.nixlore.dev>
In-Reply-To: <343380@nixpkgs.nixlore.dev>
References: <343380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343380/commits/70f1b1bb77f50e86400cb931f8b2997d74f03dc9
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kuro/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/kuro/default.nix b/pkgs/applications/misc/kuro/default.nix
index e0240b38afec..95126d1ba1f1 100644
--- a/pkgs/applications/misc/kuro/default.nix
+++ b/pkgs/applications/misc/kuro/default.nix
@@ -8,12 +8,9 @@
 , makeWrapper
 , makeDesktopItem
 , copyDesktopItems
-, electron_29
+, electron
 }:
 
-let
-  electron = electron_29;
-in
 stdenv.mkDerivation rec {
   pname = "kuro";
   version = "9.0.0";
