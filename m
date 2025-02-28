From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goose-lang: 0.9.1 -> 0.9.2
Date: Fri, 28 Feb 2025 18:47:03 +0000
Message-ID: <385866.patch.e264a0df1aef@nixpkgs.nixlore.dev>
In-Reply-To: <385866@nixpkgs.nixlore.dev>
References: <385866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385866/commits/e264a0df1aefa0ecfeb7940866eb853b56b7529a
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goose-lang/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goose-lang/package.nix b/pkgs/by-name/go/goose-lang/package.nix
index 4d2f96fca783..5cacc12e5943 100644
--- a/pkgs/by-name/go/goose-lang/package.nix
+++ b/pkgs/by-name/go/goose-lang/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "goose-lang";
-  version = "0.9.1";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
     owner = "goose-lang";
     repo = "goose";
     rev = "v${version}";
-    hash = "sha256-P26Q21MWrne1pB3/EvLYp2i8Xw7oG9Waer2hhHyco1A=";
+    hash = "sha256-LAuWd/KeVdvPY45wL8g0MBTMrRCHcu/Ti3+IUvtcFUY=";
   };
 
-  vendorHash = "sha256-HCJ8v3TSv4UrkOsRuENWVz5Z7zQ1UsOygx0Mo7MELzY=";
+  vendorHash = "sha256-URRsbRWcupgKajK96NZYudFAjolFYD5nf+QeSkUw28w=";
 
   ldflags = [
     "-s"
