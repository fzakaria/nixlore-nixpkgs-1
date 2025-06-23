From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nct6687d: 0-unstable-2025-05-17 -> 0-unstable-2025-06-19
Date: Mon, 23 Jun 2025 12:19:24 +0000
Message-ID: <419241.patch.c86ced841967@nixpkgs.nixlore.dev>
In-Reply-To: <419241@nixpkgs.nixlore.dev>
References: <419241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419241/commits/c86ced841967291650b43d712b83b9cf4cb2ec64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nct6687d/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/nct6687d/default.nix b/pkgs/os-specific/linux/nct6687d/default.nix
index c51907c9070c..d9582c190591 100644
--- a/pkgs/os-specific/linux/nct6687d/default.nix
+++ b/pkgs/os-specific/linux/nct6687d/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "nct6687d";
-  version = "0-unstable-2025-05-17";
+  version = "0-unstable-2025-06-19";
 
   src = fetchFromGitHub {
     owner = "Fred78290";
     repo = "nct6687d";
-    rev = "e2730ffad9449b81ced099bc2827efd2a8c25ddd";
-    hash = "sha256-rqCeKGcke66gDvNSlLlPEqyVKbQrFnonrIT9/GicA7k=";
+    rev = "cd6a28196ceb98531a045eb279eb6179176cdc82";
+    hash = "sha256-brJigUwQwzLsMIvJdY1CehOdYub+dsh3u3ALIn496VU=";
   };
 
   setSourceRoot = ''
