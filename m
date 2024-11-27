From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/science/electronics/kicad/addons/kikit.nix
Date: Wed, 27 Nov 2024 21:58:13 +0000
Message-ID: <359681.patch.943a522712ca@nixpkgs.nixlore.dev>
In-Reply-To: <359681@nixpkgs.nixlore.dev>
References: <359681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359681/commits/943a522712ca00962de045776801085465db2446
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: jopejoe1 <jopejoe1@missing.ninja>
---
 pkgs/applications/science/electronics/kicad/addons/kikit.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/addons/kikit.nix b/pkgs/applications/science/electronics/kicad/addons/kikit.nix
index 39d8b1b69a5c..9dbf40c26f5b 100644
--- a/pkgs/applications/science/electronics/kicad/addons/kikit.nix
+++ b/pkgs/applications/science/electronics/kicad/addons/kikit.nix
@@ -31,8 +31,7 @@ let
   targetSpec = targetSpecs.${addonName};
 in
 stdenv.mkDerivation {
-  pname = addonName;
-  name = "kicadaddon-${addonName}";
+  pname = "kicadaddon-${addonName}";
   inherit (kikit-module) src version;
 
   nativeBuildInputs = [
