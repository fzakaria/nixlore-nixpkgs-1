From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release-combined: ship Plasma 6 ISOs instead of Plasma 5
Date: Mon, 20 May 2024 15:58:18 +0000
Message-ID: <313167.patch.bf4890c37d6f@nixpkgs.nixlore.dev>
In-Reply-To: <313167@nixpkgs.nixlore.dev>
References: <313167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313167/commits/bf4890c37d6f730088346a5d4a019d58602c2841
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-combined.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 19223d46f6b9..10834da35207 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -50,7 +50,7 @@ in rec {
         (onFullSupported "nixos.dummy")
         (onAllSupported "nixos.iso_minimal")
         (onSystems ["x86_64-linux" "aarch64-linux"] "nixos.amazonImage")
-        (onFullSupported "nixos.iso_plasma5")
+        (onFullSupported "nixos.iso_plasma6")
         (onFullSupported "nixos.iso_gnome")
         (onFullSupported "nixos.manual")
         (onSystems ["x86_64-linux"] "nixos.ova")
