From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] taler-exchange: 0.14.1 -> 0.14.6-unstable-2025-03-02
Date: Thu, 27 Mar 2025 10:59:27 +0000
Message-ID: <393685.patch.52b45fcb279b@nixpkgs.nixlore.dev>
In-Reply-To: <393685@nixpkgs.nixlore.dev>
References: <393685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393685/commits/52b45fcb279b9dfcff20adff7f374851b5192b56
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taler-exchange/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/taler-exchange/package.nix b/pkgs/by-name/ta/taler-exchange/package.nix
index 208a7dfbc686..d9be94b66252 100644
--- a/pkgs/by-name/ta/taler-exchange/package.nix
+++ b/pkgs/by-name/ta/taler-exchange/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "taler-exchange";
-  version = "0.14.1";
+  version = "0.14.6-unstable-2025-03-02";
 
   src = fetchgit {
     url = "https://git.taler.net/exchange.git";
-    rev = "v${finalAttrs.version}";
+    rev = "13e058a902a3dbee9d7fe327030b88c2d126675b";
     fetchSubmodules = true;
-    hash = "sha256-DD6fX54K1q4f2d/IqC+urVpMkypDRaL3lrBoQieGviI=";
+    hash = "sha256-fqlYpFggQkB/IqD6V01ec+G4EtoNaA/FXigM+jqIMe0=";
   };
 
   patches = [ ./0001-add-TALER_TEMPLATING_init_path.patch ];
