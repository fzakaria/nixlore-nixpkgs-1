From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-codeartifact-proxy: 0.5.1 -> 0.6.0
Date: Thu, 19 Dec 2024 12:38:16 +0000
Message-ID: <366518.patch.487c9bd44571@nixpkgs.nixlore.dev>
In-Reply-To: <366518@nixpkgs.nixlore.dev>
References: <366518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366518/commits/487c9bd4457101f49f53a0fce296005c1a6481ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-codeartifact-proxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-codeartifact-proxy/package.nix b/pkgs/by-name/aw/aws-codeartifact-proxy/package.nix
index 1c6f3db87cba..423e02117daf 100644
--- a/pkgs/by-name/aw/aws-codeartifact-proxy/package.nix
+++ b/pkgs/by-name/aw/aws-codeartifact-proxy/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "aws-codeartifact-proxy";
-  version = "0.5.1";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "sktan";
     repo = "aws-codeartifact-proxy";
     rev = "v${version}";
-    hash = "sha256-289iYPI8J64nRa0PTf47/FQAEqA+rTzalz6S71vFLzs=";
+    hash = "sha256-+P0AIg5m7nePy+Yd445nVfLVxya80Om9lJTPKZeTshc=";
   };
   sourceRoot = "${src.name}/src";
 
