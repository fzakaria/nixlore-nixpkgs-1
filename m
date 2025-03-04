From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timer: 1.4.5 -> 1.4.6
Date: Tue, 04 Mar 2025 21:40:08 +0000
Message-ID: <387112.patch.c597c809b30f@nixpkgs.nixlore.dev>
In-Reply-To: <387112@nixpkgs.nixlore.dev>
References: <387112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387112/commits/c597c809b30f1fb41eab550c9e3b6bce3e211874
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/timer/package.nix b/pkgs/by-name/ti/timer/package.nix
index c5b78c80b3f0..c19a23e153ad 100644
--- a/pkgs/by-name/ti/timer/package.nix
+++ b/pkgs/by-name/ti/timer/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "timer";
-  version = "1.4.5";
+  version = "1.4.6";
 
   src = fetchFromGitHub {
     owner = "caarlos0";
     repo = "timer";
     rev = "v${version}";
-    hash = "sha256-nHQPTinrSXMeZeiZC16drliFf0ib9+gjxJr9oViZqOc=";
+    hash = "sha256-Y4goNURzWl3DGeR14jEB87IJSNhSRqoF+/7zjGQ+19E=";
   };
 
-  vendorHash = "sha256-mE/C4S2gqcFGfnmCeMS/VpQwXHrI8SXos0M1+rV3hPo=";
+  vendorHash = "sha256-RMVlCWPezi0mCq3hsJrEHK5pw7dN/wnLHFYvmxaNCBM=";
 
   ldflags = [
     "-s"
