From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heimdall: 2.2.1 -> 2.2.2
Date: Tue, 17 Jun 2025 21:15:18 +0000
Message-ID: <417652.patch.152b0171428d@nixpkgs.nixlore.dev>
In-Reply-To: <417652@nixpkgs.nixlore.dev>
References: <417652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417652/commits/152b0171428d7cf108baae293279c66e7a6bbeb4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heimdall/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/heimdall/package.nix b/pkgs/by-name/he/heimdall/package.nix
index 6ab267055764..8d9d67ee00cc 100644
--- a/pkgs/by-name/he/heimdall/package.nix
+++ b/pkgs/by-name/he/heimdall/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "heimdall";
-  version = "2.2.1";
+  version = "2.2.2";
 
   src = fetchFromSourcehut {
     owner = "~grimler";
     repo = "Heimdall";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-x+mDTT+oUJ4ffZOmn+UDk3+YE5IevXM8jSxLKhGxXSM=";
+    hash = "sha256-ga2hAZhsKosEG//qXEf+1vhJYtsHwyq6QvMlZaSFIgQ=";
   };
 
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
