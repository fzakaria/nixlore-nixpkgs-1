From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komac: 2.10.1 -> 2.11.0
Date: Mon, 10 Mar 2025 17:20:28 +0000
Message-ID: <388758.patch.9f9f8ac56b92@nixpkgs.nixlore.dev>
In-Reply-To: <388758@nixpkgs.nixlore.dev>
References: <388758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388758/commits/9f9f8ac56b92835a03957dcb2fd125abc3baf30f
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/russellbanks/Komac/releases/tag/v2.11.0
---
 pkgs/by-name/ko/komac/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
index 27300b4ce7a8..5de39d7f4316 100644
--- a/pkgs/by-name/ko/komac/package.nix
+++ b/pkgs/by-name/ko/komac/package.nix
@@ -16,18 +16,18 @@
   bzip2,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
-  version = "2.10.1";
+  pname = "komac";
+  version = "2.11.0";
+
   src = fetchFromGitHub {
     owner = "russellbanks";
     repo = "Komac";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oqnFenSFWCe3vax5mqstvNNTFWOecLOkuhJzaxv78yE=";
+    hash = "sha256-iohqtbzebX/1hkAwEe6UT6cw0BOQF5Ec5MS5ycrHoNU=";
   };
 
-  pname = "komac";
-
   useFetchCargoVendor = true;
-  cargoHash = "sha256-g7R4Vk6bFaJ5TA4IdeXRiFzZOcj1T4JY3HsOt+Zx2mU=";
+  cargoHash = "sha256-LvYweWuMytBcke1lKNmIPeFFfjEqzR07vO2MQQ37ASY=";
 
   nativeBuildInputs =
     [
