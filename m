From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clerk: 4.0.5-unstable-2023-10-07 -> 0-unstable-2024-02-20
Date: Sun, 03 Nov 2024 00:14:10 +0000
Message-ID: <353247.patch.ca644d386a24@nixpkgs.nixlore.dev>
In-Reply-To: <353247@nixpkgs.nixlore.dev>
References: <353247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353247/commits/ca644d386a24e551ec506e1de5efcada3010f042
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clerk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clerk/package.nix b/pkgs/by-name/cl/clerk/package.nix
index 2470e4c5369c..9ff0290a2379 100644
--- a/pkgs/by-name/cl/clerk/package.nix
+++ b/pkgs/by-name/cl/clerk/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation {
   pname = "clerk";
-  version = "4.0.5-unstable-2023-10-07";
+  version = "0-unstable-2024-02-20";
 
   src = fetchFromGitHub {
     owner = "carnager";
     repo = "clerk";
-    rev = "907138d8fc2b1709fb49d062d0b663a48eb210bd";
-    hash = "sha256-V2nDLq2ViC5Twve0EILBEYOdEavqgYB/TQq/T+ftfmk=";
+    rev = "a3c4a0b88597e8194a5b29a20bc9eab1a12f4de9";
+    hash = "sha256-UlACMlH4iYj1l/GIpBf6Pb7MuRHWlgxLPgAqzc+Zol8=";
   };
 
   nativeBuildInputs = [
