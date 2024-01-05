From: "TheDuckWithAMonocle" <theduckwithamonocle@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] corrected hash
Date: Fri, 05 Jan 2024 09:23:22 +0000
Message-ID: <278901.patch.04953434ac9b@nixpkgs.nixlore.dev>
In-Reply-To: <278901@nixpkgs.nixlore.dev>
References: <278901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278901/commits/04953434ac9b73249703cbcc1e334df8a1d8d0d3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/lbry/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/lbry/default.nix b/pkgs/applications/video/lbry/default.nix
index 74ab6f11fa98..e23f4b7c43e8 100644
--- a/pkgs/applications/video/lbry/default.nix
+++ b/pkgs/applications/video/lbry/default.nix
@@ -12,7 +12,7 @@ in appimageTools.wrapAppImage rec {
     src = fetchurl {
       url = "https://github.com/lbryio/lbry-desktop/releases/download/v${version}/LBRY_${version}.AppImage";
       # Gotten from latest-linux.yml
-      hash = "sha512-6AhlSq0NiOxPx25uMYrQypPiiFtJzI/vZMns/l5ALFZ4BKlLtUVqLv1DvVcnuYxmuTMvw6Ylf4Whr/Knp8lRbA==";
+      hash = "sha256-4a66bc7b7035b5fec99a7952e266ed945f7c3b0e5a44fab0f9a5288adcc28e69=";
     };
   };
 
