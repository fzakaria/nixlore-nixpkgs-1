From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colorized-logs: 2.6 -> 2.7
Date: Sat, 29 Mar 2025 12:38:25 +0000
Message-ID: <394307.patch.2dd8fc5882c5@nixpkgs.nixlore.dev>
In-Reply-To: <394307@nixpkgs.nixlore.dev>
References: <394307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394307/commits/2dd8fc5882c554cf30d40bfcae84962d86cad0b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colorized-logs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/colorized-logs/package.nix b/pkgs/by-name/co/colorized-logs/package.nix
index 15aef5d3ea8b..f08531461b96 100644
--- a/pkgs/by-name/co/colorized-logs/package.nix
+++ b/pkgs/by-name/co/colorized-logs/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "colorized-logs";
-  version = "2.6";
+  version = "2.7";
 
   src = fetchFromGitHub {
     owner = "kilobyte";
     repo = "colorized-logs";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-QiZeIYeIWA3C7wYi2G2EItdW+jLjVrCbIYllur/RtY8=";
+    hash = "sha256-m7M/1OuWDUflxTA4E6cSeg7BqkEW8eB/wIgq+z97K/g=";
   };
 
   nativeBuildInputs = [
