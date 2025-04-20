From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yoink: 0.5.0 -> 1.0.1
Date: Sun, 20 Apr 2025 02:38:50 +0000
Message-ID: <400231.patch.e72dfa39891e@nixpkgs.nixlore.dev>
In-Reply-To: <400231@nixpkgs.nixlore.dev>
References: <400231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400231/commits/e72dfa39891eb149cbfb69c3a8a3f2ac4fa428df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yoink/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yo/yoink/package.nix b/pkgs/by-name/yo/yoink/package.nix
index 8a816e104506..558cca0f8b99 100644
--- a/pkgs/by-name/yo/yoink/package.nix
+++ b/pkgs/by-name/yo/yoink/package.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "0.5.0";
+  version = "1.0.1";
 in
 buildGoModule {
   pname = "yoink";
@@ -15,10 +15,10 @@ buildGoModule {
     owner = "MrMarble";
     repo = "yoink";
     rev = "v${version}";
-    hash = "sha256-9ftlAECywF4khH279h2qcSvKRDQX2I7GDQ7EYcEybL0=";
+    hash = "sha256-yI3koHVeZWkujpiO0qLj1i4m5l5BiZNZE5ix+IKFwyc=";
   };
 
-  vendorHash = "sha256-cnfh2D/k4JP9BNlI+6FVLBFyk5XMIYG/DotUdAZaY0Q=";
+  vendorHash = "sha256-P1bkugMaVKCvVx7y8g/elsEublHPA0SgeKzWiQCi4vs=";
 
   meta = {
     homepage = "https://github.com/MrMarble/yoink";
