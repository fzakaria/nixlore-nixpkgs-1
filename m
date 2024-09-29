From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefly-iii: 6.1.20 -> 6.1.21
Date: Sun, 29 Sep 2024 08:17:07 +0000
Message-ID: <345244.patch.408f30b3636b@nixpkgs.nixlore.dev>
In-Reply-To: <345244@nixpkgs.nixlore.dev>
References: <345244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345244/commits/408f30b3636b1399eebc0fb54ad0f32d074d4761
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 170923d16b7d8883592336ff4d23b22db6a6a724)
---
 pkgs/by-name/fi/firefly-iii/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
index cff12858c710..566261a386ee 100644
--- a/pkgs/by-name/fi/firefly-iii/package.nix
+++ b/pkgs/by-name/fi/firefly-iii/package.nix
@@ -12,7 +12,7 @@
 
 let
   pname = "firefly-iii";
-  version = "6.1.20";
+  version = "6.1.21";
   phpPackage = php83;
   npmDepsHash = "sha256-N4o7FKdya6bGakNKNq2QUV8HKRfuov5ahvbjR/rsimU=";
 
@@ -20,7 +20,7 @@ let
     owner = "firefly-iii";
     repo = "firefly-iii";
     rev = "v${version}";
-    hash = "sha256-vb9pGupa4cRy/p9iHJT7SMNchRQSU9Nnh6FphEcvt+k=";
+    hash = "sha256-jadxzUhOb3G/DwJk8IV4IcwjmxgrrriVMVwj1cYFHEA=";
   };
 in
 
