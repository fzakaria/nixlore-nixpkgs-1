From: "Johannes Kleine" <linux@cj-k.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makemkv: 2.0.0 -> 2.1.0
Date: Sat, 12 Dec 2026 00:53:04 +0000
Message-ID: <601114.patch.5153d401f1ea@nixpkgs.nixlore.dev>
In-Reply-To: <601114@nixpkgs.nixlore.dev>
References: <601114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601114/commits/5153d401f1eaef26dfa45aa92eb19bbeecd16253
X-GitHub-Login: JohannesKleine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #601067
---
 pkgs/by-name/ma/makemkv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/makemkv/package.nix b/pkgs/by-name/ma/makemkv/package.nix
index 4b0e44af98df..53d8a070329f 100644
--- a/pkgs/by-name/ma/makemkv/package.nix
+++ b/pkgs/by-name/ma/makemkv/package.nix
@@ -27,19 +27,19 @@ stdenv.mkDerivation (
         "https://www.makemkv.com/download/makemkv-bin-${version}.tar.gz"
         "https://www.makemkv.com/download/old/makemkv-bin-${version}.tar.gz"
       ];
-      hash = "sha256-8SZedIdaGG79+7vsdFmmTpaQM1FeU8vE2AXwo3TwoSQ=";
+      hash = "sha256-T4udI7ymchGT+vZb6IrPoCUTp6aDy03q+HzxcXDFG3k=";
     };
     srcs.oss = fetchurl {
       urls = [
         "https://www.makemkv.com/download/makemkv-oss-${version}.tar.gz"
         "https://www.makemkv.com/download/old/makemkv-oss-${version}.tar.gz"
       ];
-      hash = "sha256-Q1MWstIZ60jIgFJlV63dB2tfXm3lFxQkx2UfnKyVsWE=";
+      hash = "sha256-NSEj5HAwskRYF5APRVOUCTXpc0kIMeW64Q3HJJA/MWE=";
     };
   in
   {
     pname = "makemkv";
-    version = "2.0.0";
+    version = "2.1.0";
 
     srcs = lib.attrValues finalAttrs.passthru.srcs;
     sourceRoot = "makemkv-oss-${version}";
