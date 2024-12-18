From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dpdk: 23.11 -> 23.11.3
Date: Wed, 18 Dec 2024 19:19:47 +0000
Message-ID: <366264.patch.1a0f46204e83@nixpkgs.nixlore.dev>
In-Reply-To: <366264@nixpkgs.nixlore.dev>
References: <366264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366264/commits/1a0f46204e83cdb42b071209282b1b3a1664dde0
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2024-11614.

Logs:
https://git.dpdk.org/dpdk-stable/log/?h=v23.11.3
---
 pkgs/by-name/dp/dpdk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dp/dpdk/package.nix b/pkgs/by-name/dp/dpdk/package.nix
index f49a723e2b0a..47b0d6eeced6 100644
--- a/pkgs/by-name/dp/dpdk/package.nix
+++ b/pkgs/by-name/dp/dpdk/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation rec {
   pname = "dpdk";
-  version = "23.11";
+  version = "23.11.3";
 
   src = fetchurl {
     url = "https://fast.dpdk.org/rel/dpdk-${version}.tar.xz";
-    sha256 = "sha256-ZPpY/fyelRDo5BTjvt0WW9PUykZaIxsoAyP4PNU/2GU=";
+    hash = "sha256-jlGDa8ZSTgUS+J7sonUyAh/gzMf3ZM8jjuKD5/QWwYU=";
   };
 
   nativeBuildInputs = [
