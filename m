From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xlockmore: set mainprogram to xlock
Date: Tue, 08 Oct 2024 17:48:53 +0000
Message-ID: <347319.patch.723c4a673591@nixpkgs.nixlore.dev>
In-Reply-To: <347319@nixpkgs.nixlore.dev>
References: <347319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347319/commits/723c4a673591de18ef1d7915881de9077ffca6de
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows using `nix run nixpkgs#xlockmore`.
---
 pkgs/misc/screensavers/xlockmore/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/screensavers/xlockmore/default.nix b/pkgs/misc/screensavers/xlockmore/default.nix
index d99c9fd7fcff..beb45b31a837 100644
--- a/pkgs/misc/screensavers/xlockmore/default.nix
+++ b/pkgs/misc/screensavers/xlockmore/default.nix
@@ -38,5 +38,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ pSub ];
     platforms = platforms.linux;
+    mainProgram = "xlock";
   };
 }
