From: "lyranico" <lyranico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] mihomo-party: remove wrapGAppsHook3
Date: Thu, 13 Feb 2025 22:05:45 +0000
Message-ID: <381874.patch.9aae517513c3@nixpkgs.nixlore.dev>
In-Reply-To: <381874@nixpkgs.nixlore.dev>
References: <381874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381874/commits/9aae517513c32643717a82a505a92aecb647f88e
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mihomo-party/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/mi/mihomo-party/package.nix b/pkgs/by-name/mi/mihomo-party/package.nix
index 9dcf3279ca42..c510a4dd2f8b 100644
--- a/pkgs/by-name/mi/mihomo-party/package.nix
+++ b/pkgs/by-name/mi/mihomo-party/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchurl,
   dpkg,
-  wrapGAppsHook3,
   autoPatchelfHook,
   nss,
   nspr,
@@ -43,7 +42,6 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     dpkg
-    wrapGAppsHook3
     autoPatchelfHook
   ];
 
