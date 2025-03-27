From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonraker: 0.9.3-unstable-2025-03-14 -> 0.9.3-unstable-2025-03-26
Date: Thu, 27 Mar 2025 00:01:34 +0000
Message-ID: <393552.patch.7f4eadd55ba3@nixpkgs.nixlore.dev>
In-Reply-To: <393552@nixpkgs.nixlore.dev>
References: <393552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393552/commits/7f4eadd55ba3794bf27140b4a4b51bf27bc6180b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moonraker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/moonraker/package.nix b/pkgs/by-name/mo/moonraker/package.nix
index d5115ecbb6bf..750640084665 100644
--- a/pkgs/by-name/mo/moonraker/package.nix
+++ b/pkgs/by-name/mo/moonraker/package.nix
@@ -35,13 +35,13 @@ let
 in
 stdenvNoCC.mkDerivation rec {
   pname = "moonraker";
-  version = "0.9.3-unstable-2025-03-14";
+  version = "0.9.3-unstable-2025-03-26";
 
   src = fetchFromGitHub {
     owner = "Arksine";
     repo = "moonraker";
-    rev = "ebaa6645b2bcaa593d99e863530c52a84c69b470";
-    sha256 = "sha256-4SefHXWT/P4F/RSpnLwAu34f8qs7lKW7O7NqOR2k9cE=";
+    rev = "b90c96524cd4aa5579ebc9899fd7812c1e756d86";
+    sha256 = "sha256-oXdZdSoxfDNGR2n1L41zAG1aRzxeLTHtTmIUe2nWu/I=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
