From: "Xano-verse" <alexcdelg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] sxwm: removed callPackage and package reference altogether This package is now in pkgs/by-name/sx as recommended by the error in my previous PR
Date: Mon, 19 May 2025 12:09:46 +0000
Message-ID: <408696.patch.d476cf85a667@nixpkgs.nixlore.dev>
In-Reply-To: <408696@nixpkgs.nixlore.dev>
References: <408696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408696/commits/d476cf85a6679a569f9532a5a674b51140d130b4
X-GitHub-Login: xan-verse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 009e6abb8aa5..1ba7ce5705b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14076,8 +14076,6 @@ with pkgs;
     waylandSupport = true;
   };
 
-  sxwm = callPackage ../applications/window-managers/sxwm { };
-
   syncplay = python3.pkgs.callPackage ../applications/networking/syncplay { };
 
   syncplay-nogui = syncplay.override { enableGUI = false; };
