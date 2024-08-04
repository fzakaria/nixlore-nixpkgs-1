From: "arathunku" <m@forys.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terramate: 0.9.0 -> 0.10.0
Date: Sun, 04 Aug 2024 05:55:58 +0000
Message-ID: <332169.patch.ee3d03610238@nixpkgs.nixlore.dev>
In-Reply-To: <332169@nixpkgs.nixlore.dev>
References: <332169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332169/commits/ee3d036102388342fb0bee12ff395c96f8e1a7db
X-GitHub-Login: arathunku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [v0.10.0 release](https://github.com/terramate-io/terramate/releases/tag/v0.10.0)
- [v0.9.4 release](https://github.com/terramate-io/terramate/releases/tag/v0.9.4)
- [v0.9.3 release](https://github.com/terramate-io/terramate/releases/tag/v0.9.3)
- [v0.9.2 release](https://github.com/terramate-io/terramate/releases/tag/v0.9.2)
- [v0.9.1 release](https://github.com/terramate-io/terramate/releases/tag/v0.9.1)
---
 pkgs/development/tools/misc/terramate/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/terramate/default.nix b/pkgs/development/tools/misc/terramate/default.nix
index 2c9c8f5de207..90bf025f814f 100644
--- a/pkgs/development/tools/misc/terramate/default.nix
+++ b/pkgs/development/tools/misc/terramate/default.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "terramate";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "terramate-io";
     repo = "terramate";
     rev = "v${version}";
-    hash = "sha256-052pw091okx564tzN3Ookw2xZmW12svI49Ll5MIWMu0=";
+    hash = "sha256-SAMtEo84P5sxQ3JFU4evt2ycL1tg2yrLoWipWi4KObE=";
   };
 
-  vendorHash = "sha256-lJL8THy0wXrKTSPdnBxollgZkaHMhvw3MbuiacyR6GE=";
+  vendorHash = "sha256-TOntPPtynr333rX0wlb2pIeEwcNzyWP3wFqPoMz6LK0=";
 
   # required for version info
   nativeBuildInputs = [ git ];
