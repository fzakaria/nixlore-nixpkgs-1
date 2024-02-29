From: "Martino Fontana" <tinozzo123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] citra: default Discord RPC to false
Date: Thu, 29 Feb 2024 20:34:47 +0000
Message-ID: <292404.patch.e87ec1228f1a@nixpkgs.nixlore.dev>
In-Reply-To: <292404@nixpkgs.nixlore.dev>
References: <292404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292404/commits/e87ec1228f1a7315c6dc15ace10fc097c1108f30
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/citra/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/citra/generic.nix b/pkgs/applications/emulators/citra/generic.nix
index d855d334247c..d247a181e07c 100644
--- a/pkgs/applications/emulators/citra/generic.nix
+++ b/pkgs/applications/emulators/citra/generic.nix
@@ -34,7 +34,7 @@
 , enableQtTranslation ? enableQt, qttools
 , enableWebService ? true
 , enableCubeb ? true, cubeb
-, useDiscordRichPresence ? true, rapidjson
+, useDiscordRichPresence ? false, rapidjson
 }:
 stdenv.mkDerivation {
   inherit pname version src;
