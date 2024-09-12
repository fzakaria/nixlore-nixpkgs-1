From: "bleetube" <git@blee.tube>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lnd: 0.18.2 -> 0.18.3
Date: Thu, 12 Sep 2024 22:27:35 +0000
Message-ID: <341462.patch.19cc622e056c@nixpkgs.nixlore.dev>
In-Reply-To: <341462@nixpkgs.nixlore.dev>
References: <341462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341462/commits/19cc622e056c0f896e9e280bdff9a459708635ee
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0043156d184c61a084a79972e9fb99f2622054dc)
---
 pkgs/applications/blockchains/lnd/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/blockchains/lnd/default.nix b/pkgs/applications/blockchains/lnd/default.nix
index 52bb90511c3a..c9ba7e7d2dd7 100644
--- a/pkgs/applications/blockchains/lnd/default.nix
+++ b/pkgs/applications/blockchains/lnd/default.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "lnd";
-  version = "0.18.2-beta";
+  version = "0.18.3-beta";
 
   src = fetchFromGitHub {
     owner = "lightningnetwork";
     repo = "lnd";
     rev = "v${version}";
-    hash = "sha256-qqvLnJlFGeCizm6T9iUwvYLjWpAeZwbuzQlUUopwrjc=";
+    hash = "sha256-CNCMVYuLUVmNgW5YTTn3TR1+2UCLbF3/gXXZWiREj/E=";
   };
 
-  vendorHash = "sha256-BxNtZzwmKJ/kZk7ndtEUC4bMGpd8LEhFFu4Z49bKydE=";
+  vendorHash = "sha256-dr8Ra8ywy+Zow8JF3K21XZ7lDIIdxvjRz+OD3E+348o=";
 
   subPackages = [ "cmd/lncli" "cmd/lnd" ];
 
