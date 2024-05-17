From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] electron_29-bin: 29.3.0 -> 29.4.0
Date: Fri, 17 May 2024 11:49:58 +0000
Message-ID: <312431.patch.3193012c50e6@nixpkgs.nixlore.dev>
In-Reply-To: <312431@nixpkgs.nixlore.dev>
References: <312431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312431/commits/3193012c50e69c2be83183a5186e2a92c0943fe4
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v29.4.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v29.3.0...v29.4.0
- Fixes CVE-2024-3914
- Fixes CVE-2024-4058
- Fixes CVE-2024-4060
- Fixes CVE-2024-4558
- Fixes CVE-2024-22017
---
 pkgs/development/tools/electron/binary/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/default.nix b/pkgs/development/tools/electron/binary/default.nix
index b628cbdcdfdb..d6e19f71745a 100644
--- a/pkgs/development/tools/electron/binary/default.nix
+++ b/pkgs/development/tools/electron/binary/default.nix
@@ -185,12 +185,12 @@ rec {
     headers = "07iv5fh0yxv17c1akb2j4ab5xhv29d9zsgi6dm2r0n4pnf72wxwr";
   };
 
-  electron_29-bin = mkElectron "29.3.0" {
-    armv7l-linux = "51a8b2d67ae58b01919d6eb9e8eef255cd4bb3475b3acaf58ed1b8dc2448f206";
-    aarch64-linux = "bd74743eb03a77f40b65739b9ca751af264c6f428e16728d7e0332a4c94789a9";
-    x86_64-linux = "7274fe2bbb2e3b71f8fc084921e22d10e529220d380a354827b274f9567261da";
-    x86_64-darwin = "88873a315ddd2a70b82e83f2cb7495c0d9d7c7fb5c9ad14fcfee16af4ab89d5e";
-    aarch64-darwin = "b3145bbd45007918c2365b1df59a35b4d0636222cd43eea4803580de36b9a17d";
-    headers = "1smvjlgdp3ailmh0fvxj96p7cnvls19w7kdwn62v1s3xpl84b915";
+  electron_29-bin = mkElectron "29.4.0" {
+    armv7l-linux = "c5e92943ad78b4e41a32ae53c679e148ea2ae09f95f914b1834dbdbae578ba91";
+    aarch64-linux = "c3764d6c3799950e3418e8e5a5a5b2c41abe421dd8bcdebf054c7c85798d9860";
+    x86_64-linux = "91e5eb374c2c85a07c2d4e99a89eb18515ff0169a49c3fa75289800e1225729e";
+    x86_64-darwin = "8ed7924f77a5c43c137a57097c5c47c2e8e9a78197e18af11a767c98035c123e";
+    aarch64-darwin = "c16d05f1231bb3c77da05ab236b454b3a2b6a642403be51e7c9b16cd2c421a19";
+    headers = "0macff2ir515szp2nd6jimnpg9ig87whhfi08h2hwaxp4xn9j5hn";
   };
 }
