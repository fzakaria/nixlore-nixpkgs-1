From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] rPackages.rtracklayer: fixed build by adding curl.dev
Date: Fri, 26 Apr 2024 08:21:35 +0000
Message-ID: <306933.patch.123c9eefb4f4@nixpkgs.nixlore.dev>
In-Reply-To: <306933@nixpkgs.nixlore.dev>
References: <306933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306933/commits/123c9eefb4f480310c45586a4bf2227b5ca7d596
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 50ca0327ae39..7aedbd9b7118 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -495,7 +495,7 @@ let
     Rsubread = [ pkgs.zlib.dev ];
     XVector = [ pkgs.zlib.dev ];
     Rsamtools = with pkgs; [ zlib.dev curl.dev bzip2 xz ];
-    rtracklayer = [ pkgs.zlib.dev ];
+    rtracklayer = with pkgs; [ zlib.dev curl.dev ];
     affyio = [ pkgs.zlib.dev ];
     snpStats = [ pkgs.zlib.dev ];
     vcfppR = [ pkgs.curl.dev pkgs.bzip2 pkgs.zlib.dev pkgs.xz];
