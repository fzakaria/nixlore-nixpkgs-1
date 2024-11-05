From: "Ben Millwood" <thebenmachine+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] factorio: Drop erictapen as a maintainer
Date: Tue, 05 Nov 2024 11:26:29 +0000
Message-ID: <353803.patch.cd78f5592bf1@nixpkgs.nixlore.dev>
In-Reply-To: <353803@nixpkgs.nixlore.dev>
References: <353803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353803/commits/cd78f5592bf17ee85e3300c9e7ab1e160d1c3b22
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In master this was done by #350453 / revision b12bcab. This part is
necessary for making the next cherry-pick apply cleanly, but applying
the whole patch here seems probably excessive.
---
 pkgs/by-name/fa/factorio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index d342f76a2d9c..01216cf70f6b 100644
--- a/pkgs/by-name/fa/factorio/package.nix
+++ b/pkgs/by-name/fa/factorio/package.nix
@@ -198,7 +198,7 @@ let
       homepage = "https://www.factorio.com/";
       sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
       license = lib.licenses.unfree;
-      maintainers = with lib.maintainers; [ Baughn elitak erictapen priegger lukegb ];
+      maintainers = with lib.maintainers; [ Baughn elitak priegger lukegb ];
       platforms = [ "x86_64-linux" ];
       mainProgram = "factorio";
     };
