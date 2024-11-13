From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] OVMF: add sigmasquadron as co-maintainer
Date: Wed, 13 Nov 2024 16:42:31 +0000
Message-ID: <355700.patch.4a972e311577@nixpkgs.nixlore.dev>
In-Reply-To: <355700@nixpkgs.nixlore.dev>
References: <355700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355700/commits/4a972e31157759d33a4651575d6c307e2117b6a8
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/applications/virtualization/OVMF/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
index 35336ad8ad3f..ac2f2f2302f5 100644
--- a/pkgs/applications/virtualization/OVMF/default.nix
+++ b/pkgs/applications/virtualization/OVMF/default.nix
@@ -205,7 +205,7 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
     homepage = "https://github.com/tianocore/tianocore.github.io/wiki/OVMF";
     license = lib.licenses.bsd2;
     platforms = metaPlatforms;
-    maintainers = with lib.maintainers; [ adamcstephens raitobezarius mjoerg ];
+    maintainers = with lib.maintainers; [ adamcstephens raitobezarius mjoerg sigmasquadron ];
     broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
   };
 })
