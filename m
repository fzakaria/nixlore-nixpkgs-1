From: "Kilgarragh" <126100118+Kilgarragh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] Update dm-media-converter to resolve missing dependency
Date: Wed, 15 Jan 2025 03:03:06 +0000
Message-ID: <373921.patch.da0cae797be3@nixpkgs.nixlore.dev>
In-Reply-To: <373921@nixpkgs.nixlore.dev>
References: <373921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373921/commits/da0cae797be316aedff173bf2a205ee3460b6106
X-GitHub-Login: Kilgarragh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dm-media-converter | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dm/dm-media-converter b/pkgs/by-name/dm/dm-media-converter
index b85f7ca93d43..fe9710cc1624 100644
--- a/pkgs/by-name/dm/dm-media-converter
+++ b/pkgs/by-name/dm/dm-media-converter
@@ -5,6 +5,7 @@
   lib,
   libqt5pas,
   libX11,
+  numactl,
   qtbase,
   stdenv,
   wrapQtAppsHook,
