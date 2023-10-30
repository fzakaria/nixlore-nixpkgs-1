From: =?utf-8?q?Felix_Schr=C3=B6ter?= <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] tor-browser: update licenses
Date: Mon, 30 Oct 2023 18:39:22 +0000
Message-ID: <264417.patch.b0c338990e84@nixpkgs.nixlore.dev>
In-Reply-To: <264417@nixpkgs.nixlore.dev>
References: <264417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264417/commits/b0c338990e843720afb152ce06a939551c90cc80
X-GitHub-Login: kohrar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To match licenses with mullvad-browser.

(cherry picked from commit 6bfcf791aae7ff7dfd33e7021f48f6d158a63e31)
---
 .../networking/browsers/tor-browser-bundle-bin/default.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
index f1d4051ae0dd..e408990e0a02 100644
--- a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
+++ b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
@@ -477,7 +477,7 @@ stdenv.mkDerivation rec {
     # MPL2.0+, GPL+, &c.  While it's not entirely clear whether
     # the compound is "libre" in a strict sense (some components place certain
     # restrictions on redistribution), it's free enough for our purposes.
-    license = licenses.free;
+    license = with licenses; [ mpl20 lgpl21Plus lgpl3Plus free ];
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
   };
 })
