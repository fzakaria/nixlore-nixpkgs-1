From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] secp256k1: 0.5.1 -> 0.6.0
Date: Fri, 08 Nov 2024 16:12:33 +0000
Message-ID: <354528.patch.2b32ebcaf001@nixpkgs.nixlore.dev>
In-Reply-To: <354528@nixpkgs.nixlore.dev>
References: <354528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354528/commits/2b32ebcaf001e22f57e44f9e5fca4c49c5327cd5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/secp256k1/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/secp256k1/package.nix b/pkgs/by-name/se/secp256k1/package.nix
index e7710b7d151e..1da8079995fe 100644
--- a/pkgs/by-name/se/secp256k1/package.nix
+++ b/pkgs/by-name/se/secp256k1/package.nix
@@ -7,13 +7,13 @@
 stdenv.mkDerivation rec {
   pname = "secp256k1";
 
-  version = "0.5.1";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "bitcoin-core";
     repo = "secp256k1";
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-IYvvBob8e82EiPLX9yA8fd+KWrMri1rI5csp81rAdrg=";
+    sha256 = "sha256-pCSNUSrPyN/lLYZm7zK/b9LICkThXOr6JAyFvHZSPW0=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
