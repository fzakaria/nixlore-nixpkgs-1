From: "Solomon Victorino" <git@solomonvictorino.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oqs-provider: fix hash for retagged 0.7.0
Date: Sun, 13 Oct 2024 23:00:25 +0000
Message-ID: <348371.patch.4e882da3af28@nixpkgs.nixlore.dev>
In-Reply-To: <348371@nixpkgs.nixlore.dev>
References: <348371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348371/commits/4e882da3af28f4d0fb08124d4814ac79f884d3b6
X-GitHub-Login: sgvictorino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/open-quantum-safe/oqs-provider/compare/7b6928e63d45cfb72487177748b63c7c8adc559d..f4a996fcf0a6fadcc11fde8c066ab95ec13223a0
---
 pkgs/by-name/oq/oqs-provider/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/oq/oqs-provider/package.nix b/pkgs/by-name/oq/oqs-provider/package.nix
index 17f73913fcfb..105ce97a0684 100644
--- a/pkgs/by-name/oq/oqs-provider/package.nix
+++ b/pkgs/by-name/oq/oqs-provider/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "open-quantum-safe";
     repo  = "oqs-provider";
     rev = finalAttrs.version;
-    hash = "sha256-2+TpYpZwC8vx6tGgS2waD/BQDfnbq0PJIwvX5wDDBEg=";
+    hash = "sha256-v7YIE5uzBvQHfi2hqkkRrW0F3K4haZyuoKHxAtRqQDA=";
   };
 
   nativeBuildInputs = [
