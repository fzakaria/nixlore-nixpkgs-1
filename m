From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usbguard-notifier: set meta.mainProgram
Date: Mon, 24 Feb 2025 10:53:38 +0000
Message-ID: <384735.patch.da5963dd0358@nixpkgs.nixlore.dev>
In-Reply-To: <384735@nixpkgs.nixlore.dev>
References: <384735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384735/commits/da5963dd0358692b27719c45ae83e0adc3f6a52a
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usbguard-notifier/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/us/usbguard-notifier/package.nix b/pkgs/by-name/us/usbguard-notifier/package.nix
index d9507d159d9a..ac18662c10e0 100644
--- a/pkgs/by-name/us/usbguard-notifier/package.nix
+++ b/pkgs/by-name/us/usbguard-notifier/package.nix
@@ -60,5 +60,6 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ fpletz ];
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Plus;
+    mainProgram = "usbguard-notifier";
   };
 }
