From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicli: 0.0.3 -> 1.0.0
Date: Wed, 14 May 2025 16:45:12 +0000
Message-ID: <407072.patch.d7743919041e@nixpkgs.nixlore.dev>
In-Reply-To: <407072@nixpkgs.nixlore.dev>
References: <407072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407072/commits/d7743919041e472fecdb6e220b98e6a4371873e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kicli/package.nix b/pkgs/by-name/ki/kicli/package.nix
index 3c1769bdd2ea..96d4bd9ef5e3 100644
--- a/pkgs/by-name/ki/kicli/package.nix
+++ b/pkgs/by-name/ki/kicli/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule rec {
   pname = "kicli";
-  version = "0.0.3";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "anned20";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-Mt1lHOC8gBcLQ6kArUvlPrH+Y/63mIQTCsUY2UTJE2c=";
+    hash = "sha256-NXKo+zK5HnuMXRsi29lEhoo7RCagwvZdXXPNfp4pHtc=";
   };
 
   vendorHash = "sha256-+8L/9NJ3dzP4k+LXkPD208uFGeARv7aT39bhH+R08e0=";
