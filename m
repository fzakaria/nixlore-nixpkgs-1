From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starlark: 0-unstable-2025-02-05 -> 0-unstable-2025-02-25
Date: Thu, 06 Mar 2025 15:34:27 +0000
Message-ID: <387623.patch.0c108f8e25bc@nixpkgs.nixlore.dev>
In-Reply-To: <387623@nixpkgs.nixlore.dev>
References: <387623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387623/commits/0c108f8e25bc93b7012d734f42b22c7bc2269002
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starlark/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/starlark/package.nix b/pkgs/by-name/st/starlark/package.nix
index 6c3f3bf49298..8af3be625f35 100644
--- a/pkgs/by-name/st/starlark/package.nix
+++ b/pkgs/by-name/st/starlark/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule {
   pname = "starlark";
-  version = "0-unstable-2025-02-05";
+  version = "0-unstable-2025-02-25";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "starlark-go";
-    rev = "492d3672b3f4a001a9ad46d16bfdb1ad2f891912";
-    hash = "sha256-zObkWX6IKXXsa4ZH9EjudeVgz2KK9eJn3uTa387HfKY=";
+    rev = "0d3f41d403af5d6607cdf241f12b7e0572f2cb58";
+    hash = "sha256-ZZR89U2+LhzAptNz/S2qMBKNGdf5xUbXLcLCHizhQ2A=";
   };
 
   vendorHash = "sha256-8drlCBy+KROyqXzm/c+HBe/bMVOyvwRoLHxOApJhMfo=";
