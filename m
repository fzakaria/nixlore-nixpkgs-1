From: "matt c" <matt@xhec.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix hash of source tarball
Date: Wed, 02 Oct 2024 11:35:39 +0000
Message-ID: <345912.patch.15ea3fb9ad37@nixpkgs.nixlore.dev>
In-Reply-To: <345912@nixpkgs.nixlore.dev>
References: <345912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345912/commits/15ea3fb9ad3772dc6602c5e8540e37bea9b92920
X-GitHub-Login: SomethingGeneric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/screen-pipe/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/screen-pipe/package.nix b/pkgs/by-name/sc/screen-pipe/package.nix
index 2582286d326e..618237ce3f78 100644
--- a/pkgs/by-name/sc/screen-pipe/package.nix
+++ b/pkgs/by-name/sc/screen-pipe/package.nix
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage rec {
     owner = "mediar-ai";
     repo = "screen-pipe";
     rev = "v${version}";
-    hash = "sha256-70cb41a6229a45fb150884baf9768febe41a629f3e40fb75a931150fd7341b1a=";
+    hash = "sha256-EiMbJRxsgln5ElY9/6EO2k29MK0QUyk2ThPDS7PQ64JN++E84hpOPSdugbFPVkYs";
   };
 
   cargoLock = {
