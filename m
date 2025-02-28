From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] emiluaPlugins.secp256k1: 0.5.0 -> 0.5.1
Date: Fri, 28 Feb 2025 22:52:45 +0000
Message-ID: <385926.patch.fab6de0e0d9b@nixpkgs.nixlore.dev>
In-Reply-To: <385926@nixpkgs.nixlore.dev>
References: <385926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385926/commits/fab6de0e0d9bf7d4224c01dbc55cd23c36e0594c
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/development/emilua-plugins/secp256k1/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/emilua-plugins/secp256k1/default.nix b/pkgs/development/emilua-plugins/secp256k1/default.nix
index 6b83ed573dc1..64dd6ad939ea 100644
--- a/pkgs/development/emilua-plugins/secp256k1/default.nix
+++ b/pkgs/development/emilua-plugins/secp256k1/default.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation rec {
   pname = "emilua-secp256k1";
-  version = "0.5.0";
+  version = "0.5.1";
 
   src = fetchFromGitLab {
     owner = "emilua";
     repo = "secp256k1";
     rev = "v${version}";
-    hash = "sha256-xbyDKxuU03U0k4YSD7Sahw2Z4ZSpQHwrpWcSN0F5CCw=";
+    hash = "sha256-u3o6kE1HykxH2KbrJmNTDz9IbT+e26Vxze5RzvfCfVA=";
   };
 
   buildInputs = [
