From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] afsctool: 1.7.0 -> 1.7.3
Date: Wed, 13 Nov 2024 06:05:20 +0000
Message-ID: <355590.patch.d4fb1d3a52ae@nixpkgs.nixlore.dev>
In-Reply-To: <355590@nixpkgs.nixlore.dev>
References: <355590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355590/commits/d4fb1d3a52aef8240a170a5bbb6ab75a472a0195
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/afsctool/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/filesystems/afsctool/default.nix b/pkgs/tools/filesystems/afsctool/default.nix
index 303ec05bf834..92fe70c5a523 100644
--- a/pkgs/tools/filesystems/afsctool/default.nix
+++ b/pkgs/tools/filesystems/afsctool/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "afsctool";
-  version = "1.7.0";
+  version = "1.7.3";
 
   src = fetchFromGitHub {
     owner = "RJVB";
     repo = pname;
-    rev = version;
-    hash = "sha256-rqca7gpH46hk4MEPMHqYnteYJnGpLS/gu4XP7xWqDzo=";
+    rev = "v${version}";
+    hash = "sha256-cZ0P9cygj+5GgkDRpQk7P9z8zh087fpVfrYXMRRVUAI=";
   };
 
   nativeBuildInputs = [ pkg-config cmake git ];
