From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release-combined: migrate to graphical ISO in tested set
Date: Tue, 18 Mar 2025 03:06:22 +0000
Message-ID: <390842.patch.285503065985@nixpkgs.nixlore.dev>
In-Reply-To: <390842@nixpkgs.nixlore.dev>
References: <390842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390842/commits/285503065985a52292146b854431266666b05622
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-combined.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 4167241b9e76..c118b4c9884a 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -71,8 +71,7 @@ rec {
         (onFullSupported "nixos.dummy")
         (onAllSupported "nixos.iso_minimal")
         (onSystems [ "x86_64-linux" "aarch64-linux" ] "nixos.amazonImage")
-        (onFullSupported "nixos.iso_plasma6")
-        (onFullSupported "nixos.iso_gnome")
+        (onFullSupported "nixos.iso_graphical")
         (onFullSupported "nixos.manual")
         (onSystems [ "aarch64-linux" ] "nixos.sd_image")
         (onFullSupported "nixos.tests.acme.http01-builtin")
