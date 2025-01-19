From: "Stefan Fehrenbach" <stefan.fehrenbach@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frink: 2024-05-09 -> 2025-01-07
Date: Sun, 19 Jan 2025 11:21:40 +0000
Message-ID: <375024.patch.67cde07547a1@nixpkgs.nixlore.dev>
In-Reply-To: <375024@nixpkgs.nixlore.dev>
References: <375024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375024/commits/67cde07547a12e811ad03e205678bb1f0a2119bd
X-GitHub-Login: fehrenbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frink/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/frink/package.nix b/pkgs/by-name/fr/frink/package.nix
index 818a70bfe2a0..43ddf36ab9bf 100644
--- a/pkgs/by-name/fr/frink/package.nix
+++ b/pkgs/by-name/fr/frink/package.nix
@@ -9,12 +9,12 @@
 }:
 stdenv.mkDerivation rec {
   pname = "frink";
-  version = "2024-05-09";
+  version = "2025-01-07";
 
   src = fetchurl {
     # Upstream does not provide versioned download links
-    url = "https://web.archive.org/web/20240605193919/https://frinklang.org/frinkjar/frink-tng.jar";
-    sha256 = "sha256-ceV1p9wsXprcNLhol79evswVZ1SpH5IzfSbl8st4cmU=";
+    url = "https://web.archive.org/web/20250119105218/https://frinklang.org/frinkjar/frink-tng.jar";
+    sha256 = "sha256-qsbYUUBBVILUG6oZVR3t5UaVdNew6xRvjqQBJVr76L8=";
   };
 
   dontUnpack = true;
