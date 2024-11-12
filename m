From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_lunarml:_0.2.0_=E2=86=92_0.2.1?=
Date: Tue, 12 Nov 2024 09:11:06 +0000
Message-ID: <355379.patch.ae1befab67e7@nixpkgs.nixlore.dev>
In-Reply-To: <355379@nixpkgs.nixlore.dev>
References: <355379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355379/commits/ae1befab67e74bf07dc2ffe2568f3bc6980c19dd
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lunarml/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/lunarml/package.nix b/pkgs/by-name/lu/lunarml/package.nix
index f8ea875361a3..146878853887 100644
--- a/pkgs/by-name/lu/lunarml/package.nix
+++ b/pkgs/by-name/lu/lunarml/package.nix
@@ -6,7 +6,7 @@
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
-  version = "0.2.0";
+  version = "0.2.1";
 
   pname = "lunarml";
 
@@ -14,7 +14,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "minoki";
     repo = "LunarML";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-w0DWvFegAdpJTab60cDLA+tketmMYeKApx1rCNr27i4=";
+    hash = "sha256-wNcsvtIR/MbvwAIhybc7zzbS+RgfwndQ1jdDVdte+44=";
   };
 
   outputs = [ "out" "doc" ];
