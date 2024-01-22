From: "Jose Cardoso" <65740649+asininemonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geekbench: 6.2.0 -> 6.2.2
Date: Mon, 22 Jan 2024 16:07:35 +0000
Message-ID: <282937.patch.6af1b09711af@nixpkgs.nixlore.dev>
In-Reply-To: <282937@nixpkgs.nixlore.dev>
References: <282937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282937/commits/6af1b09711af2324e6d237eafcebb1aadf8319d1
X-GitHub-Login: asininemonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/geekbench/6.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/geekbench/6.nix b/pkgs/tools/misc/geekbench/6.nix
index 4ac5f1d0e49a..51acc30af6c4 100644
--- a/pkgs/tools/misc/geekbench/6.nix
+++ b/pkgs/tools/misc/geekbench/6.nix
@@ -10,15 +10,15 @@
 
 let
   inherit (stdenv.hostPlatform.uname) processor;
-  version = "6.2.0";
+  version = "6.2.2";
   sources = {
     "x86_64-linux" = {
       url = "https://cdn.geekbench.com/Geekbench-${version}-Linux.tar.gz";
-      hash = "sha256-QoxSw825qqx1vzhzW9TZg03BPNvgOCokBWARGUhjCGY=";
+      hash = "sha256-s+Wkji9kYrrFN6Kuwem5GSibeVv0ArsEigMV4vFJh0w=";
     };
     "aarch64-linux" = {
       url = "https://cdn.geekbench.com/Geekbench-${version}-LinuxARMPreview.tar.gz";
-      hash = "sha256-m2uz5Rk34rm9Bx3j5FjFigOIKaj2c4I+uXKzU4cK4D4=";
+      hash = "sha256-osRnqiJqfoDNy2hSHGKjKqf5o0Yz8n+tq45VFuzsKqY=";
     };
   };
   geekbench_avx2 = lib.optionalString stdenv.isx86_64 "geekbench_avx2";
