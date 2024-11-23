From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openscad-unstable: 2024-10-06 -> 2024-11-10
Date: Sat, 23 Nov 2024 10:20:17 +0000
Message-ID: <358374.patch.866fec0af364@nixpkgs.nixlore.dev>
In-Reply-To: <358374@nixpkgs.nixlore.dev>
References: <358374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358374/commits/866fec0af364eaa5cefa741b18bb499ef716a54f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d063fa42f5c555c55fe7faf7a2470ac1b4d62e96)
---
 pkgs/by-name/op/openscad-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
index 4d584318c64a..3c61c0d1835b 100644
--- a/pkgs/by-name/op/openscad-unstable/package.nix
+++ b/pkgs/by-name/op/openscad-unstable/package.nix
@@ -43,12 +43,12 @@
 # clang consume much less RAM than GCC
 clangStdenv.mkDerivation rec {
   pname = "openscad-unstable";
-  version = "2024-10-06";
+  version = "2024-11-10";
   src = fetchFromGitHub {
     owner = "openscad";
     repo = "openscad";
-    rev = "4e4543d85dfb19630ffe499b75828d48d246bd22";
-    hash = "sha256-k1RjXwjigQAVKUHeAJAyJxfCr8qNkCDFq9p78sudjgs=";
+    rev = "681fff1cdcd5f67253958c39d9fefdc3762b38d8";
+    hash = "sha256-aFrlFFbpEBt4JJ3HCZLmaptomZBpCTqLD7vKIspDX74=";
     fetchSubmodules = true;  # Only really need sanitizers-cmake and MCAD
   };
 
