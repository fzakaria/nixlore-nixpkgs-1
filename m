From: "Konrad Stepniak" <konrad@stepniak.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subxt: 0.37.1 -> 0.38.0
Date: Thu, 28 Nov 2024 13:48:51 +0000
Message-ID: <359849.patch.316867fa64b7@nixpkgs.nixlore.dev>
In-Reply-To: <359849@nixpkgs.nixlore.dev>
References: <359849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359849/commits/316867fa64b76aa3f8fc9c3522d1ca5d30d2f5ce
X-GitHub-Login: th7nder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/subxt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/subxt/package.nix b/pkgs/by-name/su/subxt/package.nix
index 40fbd86b5927..80bcc27a890e 100644
--- a/pkgs/by-name/su/subxt/package.nix
+++ b/pkgs/by-name/su/subxt/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "subxt";
-  version = "0.37.1";
+  version = "0.38.0";
 
   src = fetchFromGitHub {
     owner = "paritytech";
     repo = "subxt";
     rev = "v${version}";
-    hash = "sha256-lCDjqvdjiQktyFAp3KuFHehwapd3BiLxMSLsNK+wDDo=";
+    hash = "sha256-mUW1foT3JkpsnieJutL+GZZXiTcRUklnjfoaWcH8ccE=";
   };
 
-  cargoHash = "sha256-RmeV2EYHGbMMAeerQkHcYav+RIVY68Tj66zjcFgjUfQ=";
+  cargoHash = "sha256-+psdikles6ICg2eSBGxJoiG5EZG8voR2fs6PGnOWvDc=";
 
   # Only build the command line client
   cargoBuildFlags = [ "--bin" "subxt" ];
