From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envio: 0.5.1 -> 0.6.0
Date: Fri, 27 Sep 2024 13:04:53 +0000
Message-ID: <344873.patch.c09a757e3047@nixpkgs.nixlore.dev>
In-Reply-To: <344873@nixpkgs.nixlore.dev>
References: <344873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344873/commits/c09a757e30470244a9c96c1f3b819bd69ea0cec1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/envio/package.nix b/pkgs/by-name/en/envio/package.nix
index b1037be41ac7..8e163a2c9438 100644
--- a/pkgs/by-name/en/envio/package.nix
+++ b/pkgs/by-name/en/envio/package.nix
@@ -13,16 +13,16 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "envio";
-  version = "0.5.1";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "envio-cli";
     repo = "envio";
     rev = "v${version}";
-    hash = "sha256-KhjHd+1IeKdASeYP2rPtyTmtkPcBbaruylmOwTPtFgo=";
+    hash = "sha256-3I44u8cg+w8x6/SCMOR1TlyxRLDWd130lH09CLg2q4c=";
   };
 
-  cargoHash = "sha256-qmJUARwsGln07RAX1Ab0cNDgJq7NkezuT0tZsyd48Mw=";
+  cargoHash = "sha256-hjwzGWjFID6DiQZFQPAKdY1wgJ2eGfFJtwSfVm5SZCU=";
 
   nativeBuildInputs = [ pkg-config ];
 
