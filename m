From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tyson: 0.1.1 -> 0.1.1-unstable-2024-04-10
Date: Thu, 07 Nov 2024 14:25:46 +0000
Message-ID: <354242.patch.4f8ca62fd611@nixpkgs.nixlore.dev>
In-Reply-To: <354242@nixpkgs.nixlore.dev>
References: <354242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354242/commits/4f8ca62fd61107c03c67d31e34698d2a1c183436
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/tyson/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/misc/tyson/default.nix b/pkgs/development/tools/misc/tyson/default.nix
index 2809c881c945..dab4642cb578 100644
--- a/pkgs/development/tools/misc/tyson/default.nix
+++ b/pkgs/development/tools/misc/tyson/default.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "tyson";
-  version = "0.1.1";
+  version = "0.1.1-unstable-2024-04-10";
 
   src = fetchFromGitHub {
     owner = "jetpack-io";
     repo = "tyson";
-    rev = "v${version}";
-    hash = "sha256-c4ROLn+BSX7v/4C9/IeU6HiE2YvnqDuXXGp2iZhAVk4=";
+    rev = "d6b38819db9b260928b29f4d39bf4c72841c6a01";
+    hash = "sha256-NoQJBEedV3NDNQ4PVvvjjsO7N+rq40LWKp962P+naEY=";
   };
 
-  vendorHash = "sha256-NhDv7oH8LK/vebwjs55tsCCWVhbZZd15z5ewOF5z9+Y=";
+  vendorHash = "sha256-kJIfKgVaHuCYvvTZXyuZ/Hg8z1BlW4oW6+5s1inFizg=";
 
   nativeBuildInputs = [
     installShellFiles
