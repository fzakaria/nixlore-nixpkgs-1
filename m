From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discordo: 0-unstable-2025-04-05 -> 0-unstable-2025-04-19
Date: Sun, 20 Apr 2025 03:03:40 +0000
Message-ID: <400239.patch.8c217d5d58ac@nixpkgs.nixlore.dev>
In-Reply-To: <400239@nixpkgs.nixlore.dev>
References: <400239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400239/commits/8c217d5d58acba75fbf1b0d37ee86e95a1f52c3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/discordo/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/discordo/default.nix b/pkgs/applications/networking/discordo/default.nix
index ec4705660e91..cc65d141adcb 100644
--- a/pkgs/applications/networking/discordo/default.nix
+++ b/pkgs/applications/networking/discordo/default.nix
@@ -10,16 +10,16 @@
 
 buildGoModule rec {
   pname = "discordo";
-  version = "0-unstable-2025-04-05";
+  version = "0-unstable-2025-04-19";
 
   src = fetchFromGitHub {
     owner = "ayn2op";
     repo = pname;
-    rev = "977e9c99b2c8aea2210e73541955515883931f03";
-    hash = "sha256-WFGyXfi3P0xr9bLqhBgtfAjc8fQRrmwSbvlFLPHRi5Q=";
+    rev = "c6c66c31ba0af106d45132bcf5e14540d54f24d0";
+    hash = "sha256-AYi9biVjJatG8lEGj1oJvukre+ZbFePyBZIYc5aMpXY=";
   };
 
-  vendorHash = "sha256-NKGsY/5FqLGbwyW6fVSxictDVhju0+jOJSBXQp3ZhFY=";
+  vendorHash = "sha256-NZlIZYytk3OKtIdEwVInnQhORL1iSzuWzmZjrknD71E=";
 
   env.CGO_ENABLED = 0;
 
