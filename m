From: "Borja Rojo Ilvento" <borja.rojo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update version number of Beeper, current version broken.
Date: Sun, 11 Aug 2024 18:03:24 +0000
Message-ID: <333960.patch.bf3a43137a04@nixpkgs.nixlore.dev>
In-Reply-To: <333960@nixpkgs.nixlore.dev>
References: <333960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333960/commits/bf3a43137a044bb6c5ce82ca5ba94aa55a430b4f
X-GitHub-Login: borja-rojo-ilvento
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't run everything pure in my system, so there must be some dependencies that got undercut for Beeper. But, considering this package is just a versioned installer, I would think updating the version number the the current one is the the way to go.
---
 .../networking/instant-messengers/beeper/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/beeper/default.nix b/pkgs/applications/networking/instant-messengers/beeper/default.nix
index 3651408c8b7f..f798492d1a98 100644
--- a/pkgs/applications/networking/instant-messengers/beeper/default.nix
+++ b/pkgs/applications/networking/instant-messengers/beeper/default.nix
@@ -10,7 +10,7 @@
 }:
 let
   pname = "beeper";
-  version = "3.104.7";
+  version = "3.108.3";
   name = "${pname}-${version}";
   src = fetchurl {
     url = "https://download.todesktop.com/2003241lzgn20jd/beeper-3.104.7-build-2405024h1b4qoap-x86_64.AppImage";
