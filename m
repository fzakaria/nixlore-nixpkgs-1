From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update pkgs/applications/graphics/freecad/ondsel.nix
Date: Sun, 03 Mar 2024 11:39:49 +0000
Message-ID: <292995.patch.5781e1bf41b3@nixpkgs.nixlore.dev>
In-Reply-To: <292995@nixpkgs.nixlore.dev>
References: <292995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292995/commits/5781e1bf41b332ab6032c70966e21b0de1ae297d
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Naxdy <xnaxdy@hydra-development.net>
---
 pkgs/applications/graphics/freecad/ondsel.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/freecad/ondsel.nix b/pkgs/applications/graphics/freecad/ondsel.nix
index a2dc7912c76f..ffa7548fb3dd 100644
--- a/pkgs/applications/graphics/freecad/ondsel.nix
+++ b/pkgs/applications/graphics/freecad/ondsel.nix
@@ -42,7 +42,7 @@ let
       let
         feedstock = fetchFromGitHub {
           owner = "Ondsel-Development";
-          repo = "freecad-feedstock";
+          repo = "ondsel-es-feedstock";
           rev = "386fab80c8aaa3bb1b9454aee8695c959d642bac";
           hash = "sha256-H5LbcK5iXS+QFhMayvCDSfXk2ulc6BJXWVwv97nPH9o=";
           fetchSubmodules = true;
