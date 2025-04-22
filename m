From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] gpredict: switch to fetchFromGithub tag
Date: Tue, 22 Apr 2025 07:28:32 +0000
Message-ID: <400758.patch.80a5e06e49bb@nixpkgs.nixlore.dev>
In-Reply-To: <400758@nixpkgs.nixlore.dev>
References: <400758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400758/commits/80a5e06e49bb53b866f324864f4aa5fa9ce45c97
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4a8342bbb858dfbe797dc7badd0e472dab420160)
---
 pkgs/by-name/gp/gpredict/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gp/gpredict/package.nix b/pkgs/by-name/gp/gpredict/package.nix
index 26480eb9a0d1..608bd4c3f844 100644
--- a/pkgs/by-name/gp/gpredict/package.nix
+++ b/pkgs/by-name/gp/gpredict/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "csete";
     repo = "gpredict";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-+hgjImfT3nWMBYwde7+KC/hzd84pwQbpoJvaJSNG4E8=";
   };
 
