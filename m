From: "Julius Schmitt" <juliusjedermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geogebra: linked icon to archive.org
Date: Sat, 24 Feb 2024 14:46:18 +0000
Message-ID: <291156.patch.eee4d856b9bf@nixpkgs.nixlore.dev>
In-Reply-To: <291156@nixpkgs.nixlore.dev>
References: <291156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291156/commits/eee4d856b9bff652010e18ac1ae13befe60a73ad
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a18382a83b2557c3a1fac4076cf3528c46d19802)
---
 pkgs/applications/science/math/geogebra/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/geogebra/default.nix b/pkgs/applications/science/math/geogebra/default.nix
index f4c6e724270d..62fb57115075 100644
--- a/pkgs/applications/science/math/geogebra/default.nix
+++ b/pkgs/applications/science/math/geogebra/default.nix
@@ -4,7 +4,7 @@ let
   version = "5-0-785-0";
 
   srcIcon = fetchurl {
-    url = "http://static.geogebra.org/images/geogebra-logo.svg";
+    url = "https://web.archive.org/web/20200227000442if_/https://static.geogebra.org/images/geogebra-logo.svg";
     hash = "sha256-Vd7Wteya04JJT4WNirXe8O1sfVKUgc0hKGOy7d47Xgc=";
   };
 
