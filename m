From: "TheDuckWithAMonocle" <theduckwithamonocle@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stupid mistake
Date: Fri, 05 Jan 2024 09:09:32 +0000
Message-ID: <278894.patch.8dc44e3fb016@nixpkgs.nixlore.dev>
In-Reply-To: <278894@nixpkgs.nixlore.dev>
References: <278894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278894/commits/8dc44e3fb016f6bec444f12e962a4eedaa88e29d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/lbry/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/lbry/default.nix b/pkgs/applications/video/lbry/default.nix
index 91010179c6bb..74ab6f11fa98 100644
--- a/pkgs/applications/video/lbry/default.nix
+++ b/pkgs/applications/video/lbry/default.nix
@@ -12,7 +12,7 @@ in appimageTools.wrapAppImage rec {
     src = fetchurl {
       url = "https://github.com/lbryio/lbry-desktop/releases/download/v${version}/LBRY_${version}.AppImage";
       # Gotten from latest-linux.yml
-      hash = "6AhlSq0NiOxPx25uMYrQypPiiFtJzI/vZMns/l5ALFZ4BKlLtUVqLv1DvVcnuYxmuTMvw6Ylf4Whr/Knp8lRbA==";
+      hash = "sha512-6AhlSq0NiOxPx25uMYrQypPiiFtJzI/vZMns/l5ALFZ4BKlLtUVqLv1DvVcnuYxmuTMvw6Ylf4Whr/Knp8lRbA==";
     };
   };
 
