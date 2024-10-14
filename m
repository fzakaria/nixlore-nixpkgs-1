From: "gaerfield" <gaerfield@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fix hash mismatch for rambox 2.4.0
Date: Mon, 14 Oct 2024 07:30:09 +0000
Message-ID: <348469.patch.e6fec0ca9b72@nixpkgs.nixlore.dev>
In-Reply-To: <348469@nixpkgs.nixlore.dev>
References: <348469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348469/commits/e6fec0ca9b7213f51b681d49d55c9dd46e321458
X-GitHub-Login: gaerfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/rambox/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/rambox/default.nix b/pkgs/applications/networking/instant-messengers/rambox/default.nix
index 995284672bb8..d8f898ef11c8 100644
--- a/pkgs/applications/networking/instant-messengers/rambox/default.nix
+++ b/pkgs/applications/networking/instant-messengers/rambox/default.nix
@@ -6,7 +6,7 @@ let
 
   src = fetchurl {
     url = "https://github.com/ramboxapp/download/releases/download/v${version}/Rambox-${version}-linux-x64.AppImage";
-    hash = "sha256-pm4Ji1gv5vNMgB9ZWNKMLZSUE9wBklQ/MnFOKHP+Rcc=";
+    hash = "sha256-x9GDiSkkO0zYx/veB6xSr6/9/SW6JRTGAASlvWd/P0c=";
   };
 
   desktopItem = (makeDesktopItem {
