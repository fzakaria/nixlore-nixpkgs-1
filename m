From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zstd: 1.5.5 -> 1.5.5-kernel
Date: Sun, 10 Dec 2023 14:57:59 +0000
Message-ID: <273363.patch.0eec5b9128a7@nixpkgs.nixlore.dev>
In-Reply-To: <273363@nixpkgs.nixlore.dev>
References: <273363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273363/commits/0eec5b9128a7dc526d1f5bc3f09449aa6966e3f6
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
