From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] act: 0.2.68 -> 0.2.70
Date: Sat, 16 Nov 2024 05:42:43 +0000
Message-ID: <356372.patch.5aea15ef39b0@nixpkgs.nixlore.dev>
In-Reply-To: <356372@nixpkgs.nixlore.dev>
References: <356372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356372/commits/5aea15ef39b08e5e636a0e2c34b96efdfa185d20
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nektos/act/compare/v0.2.68...v0.2.70

Bumped with `nix-shell ./maintainers/scripts/update.nix --argstr package act`

And checked with `nix-build --attr pkgs.act.passthru.tests`
---
 pkgs/by-name/ac/act/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ac/act/package.nix b/pkgs/by-name/ac/act/package.nix
index 9351d7eb1e95..7b85786b43c7 100644
--- a/pkgs/by-name/ac/act/package.nix
+++ b/pkgs/by-name/ac/act/package.nix
@@ -8,7 +8,7 @@
 }:
 
 let
-  version = "0.2.68";
+  version = "0.2.70";
 in
 buildGoModule {
   pname = "act";
@@ -18,10 +18,10 @@ buildGoModule {
     owner = "nektos";
     repo = "act";
     rev = "refs/tags/v${version}";
-    hash = "sha256-BON29uUruBoeBLoBdOgnonrVIyLZlvBW5UyWfxFgjPs=";
+    hash = "sha256-7e2ehUM3d5hcFtaahW/hrhVkpy74ufMdYwdnbsUA+WM=";
   };
 
-  vendorHash = "sha256-yxuOORShJL9nFIS5srZFI31Nyz7xFxnJCmcN8UFhyr0=";
+  vendorHash = "sha256-2fHNiquFg6I0JefqXfXRrnXxKPkNQOtQB7fznldO3GE=";
 
   doCheck = false;
 
