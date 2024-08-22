From: "Alexander Lash" <167740+abl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] add calculated vendor hash
Date: Thu, 22 Aug 2024 22:25:21 +0000
Message-ID: <336636.patch.9cd0cab0bad8@nixpkgs.nixlore.dev>
In-Reply-To: <336636@nixpkgs.nixlore.dev>
References: <336636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336636/commits/9cd0cab0bad8d62fde003211365fef5eefb79ffa
X-GitHub-Login: abl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otel-desktop-viewer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ot/otel-desktop-viewer/package.nix b/pkgs/by-name/ot/otel-desktop-viewer/package.nix
index 405fd11203b4..75084aed4ec4 100644
--- a/pkgs/by-name/ot/otel-desktop-viewer/package.nix
+++ b/pkgs/by-name/ot/otel-desktop-viewer/package.nix
@@ -22,7 +22,7 @@ buildGoModule rec {
 
   subPackages = [ "..." ];
 
-  vendorHash = "sha256-pH16DCYeW8mdnkkRi0zqioovZu9slVc3gAdhMYu2y98=";
+  vendorHash = "sha256-X6QwAFqREROADpTrDCr45OyeNXYtoBdPfyBfjVegc4w=";
 
   ldflags = [ "-s" "-w" ];
 
