From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amazonImageAutomaticSize: fix diskSize option
Date: Sun, 27 Oct 2024 17:43:07 +0000
Message-ID: <351715.patch.3ca0ed36ed6b@nixpkgs.nixlore.dev>
In-Reply-To: <351715@nixpkgs.nixlore.dev>
References: <351715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351715/commits/3ca0ed36ed6b1f1d15592ac7a6975dd0929c96e3
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index f77b9983e496..797a07ec575e 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -312,7 +312,7 @@ in rec {
         [ configuration
           versionModule
           ./maintainers/scripts/ec2/amazon-image.nix
-          ({ ... }: { amazonImage.virtualisation.diskSize = "auto"; })
+          ({ ... }: { virtualisation.diskSize = "auto"; })
         ];
     }).config.system.build.amazonImage)
 
