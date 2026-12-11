From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vivaldi: 8.3.4191.47 -> 8.3.4191.57
Date: Fri, 11 Dec 2026 16:32:38 +0000
Message-ID: <600897.patch.6820a4e2d2fe@nixpkgs.nixlore.dev>
In-Reply-To: <600897@nixpkgs.nixlore.dev>
References: <600897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600897/commits/6820a4e2d2fe91e41d8cb297b8f4271c9a769d73
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e1f19d1132ef2500539e99db911646e3be48c520)
---
 pkgs/by-name/vi/vivaldi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index 870d5294c249..8e52367a3859 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -66,7 +66,7 @@
 
 stdenv.mkDerivation rec {
   pname = "vivaldi";
-  version = "8.3.4191.47";
+  version = "8.3.4191.57";
 
   suffix =
     {
@@ -79,8 +79,8 @@ stdenv.mkDerivation rec {
     url = "https://downloads.vivaldi.com/stable/vivaldi-stable_${version}-1_${suffix}.deb";
     hash =
       {
-        aarch64-linux = "sha256-LBbZSdY9qckUORx82JiqR21/nO/xjBuhGQqgaoQvIag=";
-        x86_64-linux = "sha256-cozOsGb1GKuici3t9Yp1UoUBB/hduAx57MqBTmfRdQY=";
+        aarch64-linux = "sha256-OmKEOXKS77BrNYCyuUeeBW338WfHFUngKsbyee8u1EU=";
+        x86_64-linux = "sha256-nwRt/jP66O4GgAtOoP+10hfVfjTrsyDRXOt9EvpBnKw=";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
