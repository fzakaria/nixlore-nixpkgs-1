From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshs: 4.5.1 -> 4.7.2
Date: Tue, 21 Jan 2025 17:26:47 +0000
Message-ID: <375598.patch.5efc9303f0ec@nixpkgs.nixlore.dev>
In-Reply-To: <375598@nixpkgs.nixlore.dev>
References: <375598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375598/commits/5efc9303f0ec00558ebde011a3e4e14b90fdd556
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sshs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ss/sshs/package.nix b/pkgs/by-name/ss/sshs/package.nix
index 3d1dff4682fb..fdec7c7040db 100644
--- a/pkgs/by-name/ss/sshs/package.nix
+++ b/pkgs/by-name/ss/sshs/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "sshs";
-  version = "4.5.1";
+  version = "4.7.2";
 
   src = fetchFromGitHub {
     owner = "quantumsheep";
     repo = "sshs";
     rev = version;
-    hash = "sha256-8tIIpGEQBXfLQ/Bok4KrpDGwoYhIQz/ylg6fUc6mBdc=";
+    hash = "sha256-Xr1S6KSw3a/+TIrw2hUPpUOd22+49YMuGK2TVxfwPHU=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-U1E11NB+MVte31hfSAwhzXsId7U5uGy5C6Ubk6RPNvA=";
+  cargoHash = "sha256-Py85+zv54KHFXjhiThTPXgJQmCImXN42ePOjazjzxIQ=";
 
   passthru.tests.version = testers.testVersion { package = sshs; };
 
