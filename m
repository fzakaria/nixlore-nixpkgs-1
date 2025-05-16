From: "kmogged" <22965352+kmogged@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buckets: 0.75.0 -> 0.80.0
Date: Fri, 16 May 2025 00:29:41 +0000
Message-ID: <407486.patch.c6707a68f242@nixpkgs.nixlore.dev>
In-Reply-To: <407486@nixpkgs.nixlore.dev>
References: <407486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407486/commits/c6707a68f242197bb860ebbcf0be415aeb23548d
X-GitHub-Login: kmogged
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buckets/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bu/buckets/package.nix b/pkgs/by-name/bu/buckets/package.nix
index 4a572cf0d0cf..c0e90904add2 100644
--- a/pkgs/by-name/bu/buckets/package.nix
+++ b/pkgs/by-name/bu/buckets/package.nix
@@ -18,16 +18,16 @@ let
     .${system};
 
   # Get hash in sri format
-  # nix-prefetch-url <url> | xargs nix hash to-sri --type sha256 --extra-experimental-features nix-command
+  # nix-prefetch-url <url> | xargs nix hash convert --hash-algo sha256
   hash =
     {
-      x86_64-linux = "sha256-Gj/VDsV+ks8bhsFwU47+oBmsYOa0lQMHZeqQ3/IHm9E=";
-      aarch64-linux = "sha256-9pIT7iiarHBtHRdX5lqdfmJLJLMkugqZdprBZm5g1A8=";
+      x86_64-linux = "sha256-DK5+VT4+OCcJ4Bbv6GGs6R332GMsD1gNEmcz0iaJb1c=";
+      aarch64-linux = "sha256-Qu2YHGu0EPFaXjlUwJ7On8tOA9rqX/k8UnwADuRxoUk=";
     }
     .${system};
 
   pname = "buckets";
-  version = "0.75.0";
+  version = "0.80.0";
   src = fetchurl {
     url = "https://github.com/buckets/application/releases/download/v${version}/Buckets-linux-latest-${platform}-${version}.AppImage";
     inherit hash;
