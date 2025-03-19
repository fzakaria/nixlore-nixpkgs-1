From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadps4: 0.6.0-unstable-2025-03-10 -> 0.6.0-unstable-2025-03-18
Date: Wed, 19 Mar 2025 10:07:19 +0000
Message-ID: <391243.patch.7f6db4bf618a@nixpkgs.nixlore.dev>
In-Reply-To: <391243@nixpkgs.nixlore.dev>
References: <391243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391243/commits/7f6db4bf618acbf8f854577bd776afefc27dccc2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadps4/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index 1f17652503f2..ff35f290a91d 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -38,13 +38,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shadps4";
-  version = "0.6.0-unstable-2025-03-10";
+  version = "0.6.0-unstable-2025-03-18";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadPS4";
-    rev = "ba1eb298dec48f88431068390232e3978ae07bda";
-    hash = "sha256-LUo8IOwjlnk3jUeEAbGVmafO8XJuCGzHaZig2HAmNI0=";
+    rev = "171f755c139764d83e6fc712fcbbcc9d4c5c5956";
+    hash = "sha256-vYOI4ffKN8QPg6om3T0PUu2I/K84Y7Hn2iUfVHi7N7o=";
     fetchSubmodules = true;
   };
 
