From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zstd: 1.5.5 -> 1.5.5-kernel
Date: Sun, 31 Dec 2023 03:13:24 +0000
Message-ID: <277834.patch.a5a51eebbfb2@nixpkgs.nixlore.dev>
In-Reply-To: <277834@nixpkgs.nixlore.dev>
References: <277834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277834/commits/a5a51eebbfb24f238724fe3964f64f99f7fc4af1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/zstd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
index 75b306b368aa..46ded57ead7e 100644
--- a/pkgs/tools/compression/zstd/default.nix
+++ b/pkgs/tools/compression/zstd/default.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation rec {
   pname = "zstd";
-  version = "1.5.5";
+  version = "1.5.5-kernel";
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "zstd";
     rev = "v${version}";
-    sha256 = "sha256-tHHHIsQU7vJySrVhJuMKUSq11MzkmC+Pcsj00uFJdnQ=";
+    sha256 = "sha256-LGqv8jJQEGtlRMdrEfzD1NSVHqb0PvUPmfcrjfgPi1g=";
   };
 
   nativeBuildInputs = [ cmake ]
