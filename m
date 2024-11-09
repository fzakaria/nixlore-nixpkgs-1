From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stardust-xr-kiara: 0-unstable-2024-07-07 -> 0-unstable-2024-07-13
Date: Sat, 09 Nov 2024 13:48:09 +0000
Message-ID: <354775.patch.9bcab985ab58@nixpkgs.nixlore.dev>
In-Reply-To: <354775@nixpkgs.nixlore.dev>
References: <354775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354775/commits/9bcab985ab580ed6a1409672444cd3522745b752
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardust-xr-kiara/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stardust-xr-kiara/package.nix b/pkgs/by-name/st/stardust-xr-kiara/package.nix
index a1c6120b4582..1cc87ecca8a6 100644
--- a/pkgs/by-name/st/stardust-xr-kiara/package.nix
+++ b/pkgs/by-name/st/stardust-xr-kiara/package.nix
@@ -11,13 +11,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "stardust-xr-kiara";
-  version = "0-unstable-2024-07-07";
+  version = "0-unstable-2024-07-13";
 
   src = fetchFromGitHub {
     owner = "stardustxr";
     repo = "kiara";
-    rev = "7daaa0a2e3822d949e6c4abf93af159eae9a544a";
-    hash = "sha256-5j83e2kcCStPgbwAkr3OFjOpJIErXAPJ6z06BlmtuHE=";
+    rev = "186b00a460c9dd8179f9af42fb9a420506ac3aff";
+    hash = "sha256-e89/x66S+MpJFtqat1hYEyRVUYFjef62LDN2hQPjNVw=";
   };
 
   cargoLock = {
