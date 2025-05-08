From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rav1d: 1.0.0 -> 1.1.0
Date: Thu, 08 May 2025 21:27:40 +0000
Message-ID: <405373.patch.299494a6a53f@nixpkgs.nixlore.dev>
In-Reply-To: <405373@nixpkgs.nixlore.dev>
References: <405373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405373/commits/299494a6a53fa71b913595e3e83c9dc0a5cc7a38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rav1d/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rav1d/package.nix b/pkgs/by-name/ra/rav1d/package.nix
index 192732b0fcaa..8c2b204f672d 100644
--- a/pkgs/by-name/ra/rav1d/package.nix
+++ b/pkgs/by-name/ra/rav1d/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rav1d";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "memorysafety";
     repo = "rav1d";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8Moj3v7cxPluzNPmOmGhYuz/Qh48BnBjN7Vt4f8aY2o=";
+    hash = "sha256-OAfuUeScdjL7xIpf6pclNyo4ugRLIIcTjjf0AwoF+7o=";
   };
 
-  cargoHash = "sha256-M0j0zgDqElhG3Jgetjx2sL3rxLrShK0zTMmOXwNxBEI=";
+  cargoHash = "sha256-13j0++XHcNjkVc3VZxv2ukQvhiu+heZPgaTsA1U4MGQ=";
 
   nativeBuildInputs = [
     nasm
