From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vkquake: add meta.license
Date: Sun, 13 Jul 2025 11:05:10 +0000
Message-ID: <424801.patch.6f7b843d4371@nixpkgs.nixlore.dev>
In-Reply-To: <424801@nixpkgs.nixlore.dev>
References: <424801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424801/commits/6f7b843d437131dd9bcf1660f748803d560c5906
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Source: <https://github.com/Novum/vkQuake/blob/d5ec19e23da7b77bcb83131dada307f112a08b1c/Quake/quakever.h#L1-L19>

Related to #43716.
---
 pkgs/games/quakespasm/vulkan.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/quakespasm/vulkan.nix b/pkgs/games/quakespasm/vulkan.nix
index 70d3c792b187..0ac338de7e64 100644
--- a/pkgs/games/quakespasm/vulkan.nix
+++ b/pkgs/games/quakespasm/vulkan.nix
@@ -113,5 +113,6 @@ stdenv.mkDerivation (finalAttrs: {
       ylh
     ];
     mainProgram = "vkquake";
+    license = lib.licenses.gpl2Plus;
   };
 })
