From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rana: 0.5.4 -> 0.5.5
Date: Fri, 15 Nov 2024 16:41:28 +0000
Message-ID: <356220.patch.5dad4a179ce0@nixpkgs.nixlore.dev>
In-Reply-To: <356220@nixpkgs.nixlore.dev>
References: <356220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356220/commits/5dad4a179ce0d97a2353e0621a831d21ff7ae1f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rana/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rana/package.nix b/pkgs/by-name/ra/rana/package.nix
index 2fa2df8272b7..080dbde68d3c 100644
--- a/pkgs/by-name/ra/rana/package.nix
+++ b/pkgs/by-name/ra/rana/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rana";
-  version = "0.5.4";
+  version = "0.5.5";
 
   src = fetchFromGitHub {
     owner = "grunch";
     repo = "rana";
     rev = "refs/tags/v${version}";
-    hash = "sha256-NgbWRuwD+nfNbB6WRbDjUPJneysb85z5eqXmU31U6Mo=";
+    hash = "sha256-gzyjOCGh45zEJvc0xFkp8gAH9Kxwfc2oPeMzbrTjnk8=";
   };
 
-  cargoHash = "sha256-FMJisCR1bomswFHjIIu/24ywvQn1pv/7QHiEmaBV4a8=";
+  cargoHash = "sha256-+3QbqAGQzGT4yuGPHmT2BJkcnNmwhLTpQERTl4Ri2bk=";
 
   meta = {
     description = "Nostr public key mining tool";
