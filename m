From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] xfce: remove commentary referencing AndersonTorres
Date: Mon, 18 Nov 2024 02:44:16 +0000
Message-ID: <356857.patch.4611929638c9@nixpkgs.nixlore.dev>
In-Reply-To: <356857@nixpkgs.nixlore.dev>
References: <356857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356857/commits/4611929638c97d42ac06beb753081da55c296766
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/mkXfceDerivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/xfce/mkXfceDerivation.nix b/pkgs/desktops/xfce/mkXfceDerivation.nix
index 7edcb6e2eef2..e0cfd96a5bf4 100644
--- a/pkgs/desktops/xfce/mkXfceDerivation.nix
+++ b/pkgs/desktops/xfce/mkXfceDerivation.nix
@@ -58,4 +58,4 @@ let
 in
 
 stdenv.mkDerivation (publicArgs // template // concatAttrLists [ template args ])
-# TODO [ AndersonTorres ]: verify if it allows using hash attribute as an option to sha256
+
