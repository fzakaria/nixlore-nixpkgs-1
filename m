From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] bodyclose: 0-unstable-2024-10-17 -> 0-unstable-2024-12-22
Date: Thu, 19 Dec 2024 12:47:54 +0000
Message-ID: <366521.patch.fe268b5b30b0@nixpkgs.nixlore.dev>
In-Reply-To: <366521@nixpkgs.nixlore.dev>
References: <366521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366521/commits/fe268b5b30b0ad27c6cd32afcec9e812bc30d1a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bodyclose/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bodyclose/package.nix b/pkgs/by-name/bo/bodyclose/package.nix
index ed791e7546c6..a563e6d4782c 100644
--- a/pkgs/by-name/bo/bodyclose/package.nix
+++ b/pkgs/by-name/bo/bodyclose/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule {
   pname = "bodyclose";
-  version = "0-unstable-2024-10-17";
+  version = "0-unstable-2024-12-22";
 
   src = fetchFromGitHub {
     owner = "timakin";
     repo = "bodyclose";
-    rev = "adbc21e6bf369ca6d936dbb140733f34867639bd";
-    hash = "sha256-GNZNzXEZnIxep5BS1sBZsMl876FwwIkOBwHAMk/73fo=";
+    rev = "1db5c5ca4d6719fe28430df1ae8d337ee2ac09c7";
+    hash = "sha256-s5bWvpV6gHGEsuiNXJl2ZuyDaffD82/rCbusov3zsyw=";
   };
 
   vendorHash = "sha256-8grdJuV8aSETsJr2VazC/3ctfnGh3UgjOWD4/xf3uC8=";
