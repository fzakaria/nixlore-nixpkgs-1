From: "David Wood" <david@davidtw.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] computecpp-unwrapped: remove davidtwco as maintainer
Date: Mon, 24 Mar 2025 14:35:59 +0000
Message-ID: <392726.patch.65909ae879a2@nixpkgs.nixlore.dev>
In-Reply-To: <392726@nixpkgs.nixlore.dev>
References: <392726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392726/commits/65909ae879a27a69321b3983af4063072bbc446b
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/computecpp-unwrapped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/computecpp-unwrapped/package.nix b/pkgs/by-name/co/computecpp-unwrapped/package.nix
index 8ee55d6dde87..0ce9d28d5c56 100644
--- a/pkgs/by-name/co/computecpp-unwrapped/package.nix
+++ b/pkgs/by-name/co/computecpp-unwrapped/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
     description = "Accelerate Complex C++ Applications on Heterogeneous Compute Systems using Open Standards";
     homepage = "https://www.codeplay.com/products/computesuite/computecpp";
     license = licenses.unfree;
-    maintainers = with maintainers; [ davidtwco ];
+    maintainers = [ ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
