From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopls: 0.24.0 -> 0.25.0-pre.2
Date: Mon, 09 Nov 2026 17:36:38 +0000
Message-ID: <585599.patch.c4c4c4f09452@nixpkgs.nixlore.dev>
In-Reply-To: <585599@nixpkgs.nixlore.dev>
References: <585599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585599/commits/c4c4c4f09452bdc5913878f1686b6e0cb0f06b30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopls/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopls/package.nix b/pkgs/by-name/go/gopls/package.nix
index ed4e667d3416..ec8fb437e5e3 100644
--- a/pkgs/by-name/go/gopls/package.nix
+++ b/pkgs/by-name/go/gopls/package.nix
@@ -11,17 +11,17 @@
 
 buildGoLatestModule (finalAttrs: {
   pname = "gopls";
-  version = "0.24.0";
+  version = "0.25.0-pre.2";
 
   src = fetchFromGitHub {
     owner = "golang";
     repo = "tools";
     tag = "gopls/v${finalAttrs.version}";
-    hash = "sha256-MX66CdQDrM8wdDmrAHRLvoKH9Y5hJ97A6Z1HrmFuHc0=";
+    hash = "sha256-z6QXubvItVIIdcr6giC+LQyH6mNJ91NeBbefydFjM9w=";
   };
 
   modRoot = "gopls";
-  vendorHash = "sha256-YGB5qzoyU4I1yp9rxaE3KZLphTcn0DJRG/Z1WvP6pVM=";
+  vendorHash = "sha256-fPnB0e+WJRNpL3ue7tbMFwqT3tMOzISfxFurx3yUGUw=";
 
   # https://github.com/golang/tools/blob/9ed98faa/gopls/main.go#L27-L30
   ldflags = [ "-X main.version=v${finalAttrs.version}" ];
