From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] swego: 1.12 -> 1.13
Date: Thu, 27 Mar 2025 02:14:27 +0000
Message-ID: <393591.patch.e5e8e2c6e4a6@nixpkgs.nixlore.dev>
In-Reply-To: <393591@nixpkgs.nixlore.dev>
References: <393591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393591/commits/e5e8e2c6e4a60a3b0480e4d6e2afd777380b02cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swego/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/swego/package.nix b/pkgs/by-name/sw/swego/package.nix
index 94318d062cdc..d0d54d94703a 100644
--- a/pkgs/by-name/sw/swego/package.nix
+++ b/pkgs/by-name/sw/swego/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "swego";
-  version = "1.12";
+  version = "1.13";
 
   src = fetchFromGitHub {
     owner = "nodauf";
     repo = "Swego";
     tag = "v${version}";
-    hash = "sha256-roaAzh6Mncu4qtaxEoXk41Mrmz/l7X1+n+Yh5skA65A=";
+    hash = "sha256-JILdtmTdDZzcjsDfH0rZo4HpTp26EPP8WKPbHhQeNN8=";
   };
 
-  vendorHash = "sha256-mJWJdwbZq042//hM3WWp2rnLC1GebckUnsIopbF858Q=";
+  vendorHash = "sha256-w2OhZq7vaVDVoRfnWPH0bFO85yGTFcO6KpDo5ulTifo=";
 
   postInstall = ''
     mv $out/bin/src $out/bin/$pname
