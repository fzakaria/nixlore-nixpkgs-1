From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wipeout-rewrite: 0-unstable-2025-04-17 -> 0-unstable-2025-04-26
Date: Sun, 27 Apr 2025 01:43:16 +0000
Message-ID: <402183.patch.6ad1f46486ef@nixpkgs.nixlore.dev>
In-Reply-To: <402183@nixpkgs.nixlore.dev>
References: <402183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402183/commits/6ad1f46486efaa941dc867ce15e3f671bdd34a29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wipeout-rewrite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wi/wipeout-rewrite/package.nix b/pkgs/by-name/wi/wipeout-rewrite/package.nix
index 99d3fed378fc..61c3285e0316 100644
--- a/pkgs/by-name/wi/wipeout-rewrite/package.nix
+++ b/pkgs/by-name/wi/wipeout-rewrite/package.nix
@@ -25,13 +25,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "wipeout-rewrite";
-  version = "0-unstable-2025-04-17";
+  version = "0-unstable-2025-04-26";
 
   src = fetchFromGitHub {
     owner = "phoboslab";
     repo = "wipeout-rewrite";
-    rev = "c2b7f2cbac2bc6ce9d56876765a2351d1b1a3401";
-    hash = "sha256-Z2AOXzpcBMSpM/zU4spIcoLBW59AHU1wQmOY9nT5mdc=";
+    rev = "38159b447c53fe9d0e3a02c82f2c20eb21138afb";
+    hash = "sha256-dB90khtdj2386SYiHxE3OYt8iJjy640/4VRXGjqh1ww=";
   };
 
   enableParallelBuilding = true;
