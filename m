From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vrcx: 2025-01-27T00.10-0ee8137 -> 2025-02-03T13.01-cea4f7b
Date: Tue, 04 Feb 2025 03:56:37 +0000
Message-ID: <379253.patch.e18d1773b371@nixpkgs.nixlore.dev>
In-Reply-To: <379253@nixpkgs.nixlore.dev>
References: <379253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379253/commits/e18d1773b371330cc7782e3c700da1e200afdbf4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vr/vrcx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vr/vrcx/package.nix b/pkgs/by-name/vr/vrcx/package.nix
index b55772ddc7f9..9b2a04ba4f8d 100644
--- a/pkgs/by-name/vr/vrcx/package.nix
+++ b/pkgs/by-name/vr/vrcx/package.nix
@@ -6,10 +6,10 @@
 }:
 let
   pname = "vrcx";
-  version = "2025-01-27T00.10-0ee8137";
+  version = "2025-02-03T13.01-cea4f7b";
   src = fetchurl {
     url = "https://github.com/Natsumi-sama/VRCX/releases/download/${version}/VRCX_${version}.AppImage";
-    hash = "sha256-kaQOME3jBLr7QJjc7rubNqFu3z+LmiP+UHe2EWYC7ek=";
+    hash = "sha256-bfx2dTsMX/i4uUQVIR1lpt1IKQPJWY17WU6nOv57gYY=";
   };
   appimageContents = appimageTools.extract {
     inherit pname src version;
