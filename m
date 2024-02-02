From: "D3vil0p3r" <vozaanthony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] sweet: add d3vil0per as maintainer
Date: Fri, 02 Feb 2024 10:56:58 +0000
Message-ID: <285776.patch.f14faca22fcf@nixpkgs.nixlore.dev>
In-Reply-To: <285776@nixpkgs.nixlore.dev>
References: <285776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285776/commits/f14faca22fcfd924ab246b31825afaa76d358e67
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit febed1adb116dbf2223ea8eb9800bb1d2fffc5d8)
---
 pkgs/data/themes/sweet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/themes/sweet/default.nix b/pkgs/data/themes/sweet/default.nix
index 2f2028675a61..308392a2450b 100644
--- a/pkgs/data/themes/sweet/default.nix
+++ b/pkgs/data/themes/sweet/default.nix
@@ -78,7 +78,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Light and dark colorful Gtk3.20+ theme";
     homepage = "https://github.com/EliverLara/Sweet";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ fuzen ];
+    maintainers = with maintainers; [ fuzen d3vil0p3r ];
     platforms = platforms.unix;
   };
-})
\ No newline at end of file
+})
