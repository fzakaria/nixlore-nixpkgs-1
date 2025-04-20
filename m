From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliqr: 0.1.26 -> 0.0.28
Date: Sun, 20 Apr 2025 08:39:06 +0000
Message-ID: <400294.patch.aebbaaa4a9cd@nixpkgs.nixlore.dev>
In-Reply-To: <400294@nixpkgs.nixlore.dev>
References: <400294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400294/commits/aebbaaa4a9cdd83905d87132ab5cf9227e9ed143
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cliqr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cliqr/package.nix b/pkgs/by-name/cl/cliqr/package.nix
index 94c8fc4b17e3..1f366163b1c1 100644
--- a/pkgs/by-name/cl/cliqr/package.nix
+++ b/pkgs/by-name/cl/cliqr/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "cliqr";
-  version = "0.1.26";
+  version = "0.0.28";
 
   src = fetchFromGitHub {
     owner = "paepckehh";
     repo = "cliqr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JM5sWVby8dSFz2YtNXgU9z5fc6EI5nnxmpQN/71kdjI=";
+    hash = "sha256-e9KZk5iYeO4bDMzyDi1OxqfJzk3ntjk6EEz2ayMESOc=";
   };
 
   vendorHash = null;
