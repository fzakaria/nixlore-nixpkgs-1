From: "D3vil0p3r" <vozaanthony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] htb-toolkit: 0-unstable-2024-04-22 -> 0-unstable-2024-09-12
Date: Thu, 12 Sep 2024 09:44:04 +0000
Message-ID: <341355.patch.d532d28e5644@nixpkgs.nixlore.dev>
In-Reply-To: <341355@nixpkgs.nixlore.dev>
References: <341355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341355/commits/d532d28e564453c942d3527eaf6159e521c93c08
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing avatar async issue on FlyPie menu.
---
 pkgs/by-name/ht/htb-toolkit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
index dbbe025bf661..1f94e2030fe0 100644
--- a/pkgs/by-name/ht/htb-toolkit/package.nix
+++ b/pkgs/by-name/ht/htb-toolkit/package.nix
@@ -15,13 +15,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "htb-toolkit";
-  version = "0-unstable-2024-04-22";
+  version = "0-unstable-2024-09-12";
 
   src = fetchFromGitHub {
     owner = "D3vil0p3r";
     repo = "htb-toolkit";
     # https://github.com/D3vil0p3r/htb-toolkit/issues/3
-    rev = "921e4b352a9dd8b3bc8ac8774e13509abd179aef";
+    rev = "b005cd275a0b00d3fb1acc22aebe1c412b11fa71";
     hash = "sha256-o91p/m06pm9qoYZZVh+qHulqHO2G7xVJQPpEvRsq+8Q=";
   };
 
