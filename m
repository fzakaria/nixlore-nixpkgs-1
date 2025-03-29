From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starlark: 0-unstable-2025-02-25 -> 0-unstable-2025-03-18
Date: Sat, 29 Mar 2025 11:41:37 +0000
Message-ID: <394292.patch.911956b3164b@nixpkgs.nixlore.dev>
In-Reply-To: <394292@nixpkgs.nixlore.dev>
References: <394292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394292/commits/911956b3164b902f10a0275fffe6e4c4eac53277
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starlark/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/starlark/package.nix b/pkgs/by-name/st/starlark/package.nix
index 8af3be625f35..5b795b307130 100644
--- a/pkgs/by-name/st/starlark/package.nix
+++ b/pkgs/by-name/st/starlark/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule {
   pname = "starlark";
-  version = "0-unstable-2025-02-25";
+  version = "0-unstable-2025-03-18";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "starlark-go";
-    rev = "0d3f41d403af5d6607cdf241f12b7e0572f2cb58";
-    hash = "sha256-ZZR89U2+LhzAptNz/S2qMBKNGdf5xUbXLcLCHizhQ2A=";
+    rev = "d9371fef63fe912333a96a4e54ff72d071cb71ad";
+    hash = "sha256-gbhn9bvt5SjOvdIEyQzMitLpS3KdOvvvR73l4E6Hap8=";
   };
 
   vendorHash = "sha256-8drlCBy+KROyqXzm/c+HBe/bMVOyvwRoLHxOApJhMfo=";
