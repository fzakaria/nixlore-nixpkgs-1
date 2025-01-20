From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] mate.mate-tweak: fix cross build
Date: Mon, 20 Jan 2025 13:21:08 +0000
Message-ID: <375316.patch.1fb6a47ecc3f@nixpkgs.nixlore.dev>
In-Reply-To: <375316@nixpkgs.nixlore.dev>
References: <375316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375316/commits/1fb6a47ecc3f472140abe5c90ad7e0fc097a42f8
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/mate-tweak/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/desktops/mate/mate-tweak/default.nix b/pkgs/desktops/mate/mate-tweak/default.nix
index a3b32f0ede77..f4e5114b5477 100644
--- a/pkgs/desktops/mate/mate-tweak/default.nix
+++ b/pkgs/desktops/mate/mate-tweak/default.nix
@@ -50,8 +50,6 @@ python3Packages.buildPythonApplication rec {
     setproctitle
   ];
 
-  strictDeps = false;
-
   dontWrapGApps = true;
 
   postPatch = ''
