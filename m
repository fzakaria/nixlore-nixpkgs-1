From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sil-abyssinica: 2.201 -> 2.300
Date: Wed, 25 Dec 2024 00:59:49 +0000
Message-ID: <368038.patch.7f0546faee1c@nixpkgs.nixlore.dev>
In-Reply-To: <368038@nixpkgs.nixlore.dev>
References: <368038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368038/commits/7f0546faee1c556ebda8987f58017c4f07fc353c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sil-abyssinica/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sil-abyssinica/package.nix b/pkgs/by-name/si/sil-abyssinica/package.nix
index 3f8e34c8264e..4f323d7544aa 100644
--- a/pkgs/by-name/si/sil-abyssinica/package.nix
+++ b/pkgs/by-name/si/sil-abyssinica/package.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "sil-abyssinica";
-  version = "2.201";
+  version = "2.300";
 
   src = fetchzip {
     url = "https://software.sil.org/downloads/r/abyssinica/AbyssinicaSIL-${version}.zip";
-    hash = "sha256-DJWp3T9uBLnztSq9r5YCSWaBjIK/0Aljg1IiU0FLrdE=";
+    hash = "sha256-3msQRxoIV1K8mjZr7xXKW54fELjNhteXZ5qg6t5+Vcg=";
   };
 
   installPhase = ''
