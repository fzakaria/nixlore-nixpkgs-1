From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_zfs=5Funstable:_2.2.4-unstable-2024-07-15_=E2=86=92?= =?utf-8?q?_2.2.4-unstable-2024-08-03?=
Date: Sat, 03 Aug 2024 12:42:01 +0000
Message-ID: <331980.patch.ea47e5c718f5@nixpkgs.nixlore.dev>
In-Reply-To: <331980@nixpkgs.nixlore.dev>
References: <331980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331980/commits/ea47e5c718f5e02377a4767bc91a5cfa8fa1ed5a
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/unstable.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
index faf3514dba3e..0f0f9fae6d09 100644
--- a/pkgs/os-specific/linux/zfs/unstable.nix
+++ b/pkgs/os-specific/linux/zfs/unstable.nix
@@ -23,8 +23,8 @@ callPackage ./generic.nix args {
   # IMPORTANT: Always use a tagged release candidate or commits from the
   # zfs-<version>-staging branch, because this is tested by the OpenZFS
   # maintainers.
-  version = "2.2.4-unstable-2024-07-15";
-  rev = "/54ef0fdf60a8e7633c38cb46e1f5bcfcec792f4e";
+  version = "2.2.4-unstable-2024-08-03";
+  rev = "722af4242062cd0c2a252fde6bfeefc4c0f3a18a";
 
   isUnstable = true;
   tests = [
@@ -49,5 +49,5 @@ callPackage ./generic.nix args {
 
   ];
 
-  hash = "sha256-7vZeIzA2yDW/gSCcS2AM3+C9qbRIbA9XbCRUxikW2+M=";
+  hash = "sha256-9p3Am4kWlkJXiXegaRh5zTrzYmqTiJJxh/M87mCdFP0=";
 }
