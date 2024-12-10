From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra: 0-unstable-2024-11-25 -> 0-unstable-2024-12-05
Date: Tue, 10 Dec 2024 17:16:59 +0000
Message-ID: <363987.patch.a90425a88084@nixpkgs.nixlore.dev>
In-Reply-To: <363987@nixpkgs.nixlore.dev>
References: <363987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363987/commits/a90425a88084d3980e003e45beea1c76471b0a81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hydra/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
index e78b195c8700..f59f77aff2d4 100644
--- a/pkgs/by-name/hy/hydra/package.nix
+++ b/pkgs/by-name/hy/hydra/package.nix
@@ -125,13 +125,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hydra";
-  version = "0-unstable-2024-11-25";
+  version = "0-unstable-2024-12-05";
 
   src = fetchFromGitHub {
     owner = "NixOS";
     repo = "hydra";
-    rev = "e75a4cbda86eed897ac853b256c8fd10829bc7e0";
-    hash = "sha256-CCiBM7jV/zLegMizyfRETiYE8XYMEqzPXFAWPwjjMFc=";
+    rev = "250668a19fa4d8ff9a6176ee6c44ca3003adedf1";
+    hash = "sha256-r+t/0U8Pp6/Lvi3s3v8nDB9xCggvxFsnCEJ9TuZvVJc=";
   };
 
   outputs = [ "out" "doc" ];
