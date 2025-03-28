From: "n" <twohexed@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] add comment about package set to null
Date: Fri, 28 Mar 2025 15:17:08 +0000
Message-ID: <394028.patch.e7e8fbc184d1@nixpkgs.nixlore.dev>
In-Reply-To: <394028@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028/commits/e7e8fbc184d18980b203e9441b9e202e4f4985ef
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/chromium.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
index 593bdf4b79ed..6a17b854cade 100644
--- a/nixos/modules/programs/chromium.nix
+++ b/nixos/modules/programs/chromium.nix
@@ -83,6 +83,7 @@ in
     programs.chromium = {
       enable = lib.mkEnableOption "Enable Chrome or Chromium browser";
 
+      # Intentionally set to `null` in order to keep the old behaviour
       package = lib.mkOption {
         type = lib.types.package;
         default = null;
