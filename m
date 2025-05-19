From: "Xano-verse" <alexcdelg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] sxwm: init 1.5 Included the new package to add, is a window manager. https://github.com/uint23/sxwm
Date: Mon, 19 May 2025 12:09:42 +0000
Message-ID: <408696.patch.666dbd72dad7@nixpkgs.nixlore.dev>
In-Reply-To: <408696@nixpkgs.nixlore.dev>
References: <408696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408696/commits/666dbd72dad7ac8dac69243543a968ed17781a34
X-GitHub-Login: xan-verse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ba7ce5705b1..009e6abb8aa5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14076,6 +14076,8 @@ with pkgs;
     waylandSupport = true;
   };
 
+  sxwm = callPackage ../applications/window-managers/sxwm { };
+
   syncplay = python3.pkgs.callPackage ../applications/networking/syncplay { };
 
   syncplay-nogui = syncplay.override { enableGUI = false; };
