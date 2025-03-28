From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hp2p: 4.1 -> 4.2
Date: Fri, 28 Mar 2025 22:12:46 +0000
Message-ID: <394125.patch.37e57731e763@nixpkgs.nixlore.dev>
In-Reply-To: <394125@nixpkgs.nixlore.dev>
References: <394125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394125/commits/37e57731e763cb991e99f3136351b0356adbaf35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hp2p/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hp/hp2p/package.nix b/pkgs/by-name/hp/hp2p/package.nix
index ecd1b0232aca..433e85657f29 100644
--- a/pkgs/by-name/hp/hp2p/package.nix
+++ b/pkgs/by-name/hp/hp2p/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hp2p";
-  version = "4.1";
+  version = "4.2";
 
   src = fetchFromGitHub {
     owner = "cea-hpc";
     repo = "hp2p";
     tag = finalAttrs.version;
-    hash = "sha256-Rrqb6M9E3WNuxhJXYfBrrv3sFQ2avU33gLZNUtU9Yuc=";
+    hash = "sha256-KuDf1VhLQRDDY3NZaNaHDVGipLmB8+1K36/W1fKnno0=";
   };
 
   enableParallelBuilding = true;
