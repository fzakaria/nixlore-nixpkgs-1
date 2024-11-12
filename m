From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] trinity: 1.9-unstable-2023-07-10 -> 1.9-unstable-2024-09-19
Date: Tue, 12 Nov 2024 13:57:21 +0000
Message-ID: <355437.patch.25a1708f211b@nixpkgs.nixlore.dev>
In-Reply-To: <355437@nixpkgs.nixlore.dev>
References: <355437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355437/commits/25a1708f211bd39dc54d4f325d590e48cb3f1d21
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trinity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trinity/package.nix b/pkgs/by-name/tr/trinity/package.nix
index 799477e198b5..ba745c5252dd 100644
--- a/pkgs/by-name/tr/trinity/package.nix
+++ b/pkgs/by-name/tr/trinity/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "trinity";
-  version = "1.9-unstable-2023-07-10";
+  version = "1.9-unstable-2024-09-19";
 
   src = fetchFromGitHub {
     owner = "kernelslacker";
     repo = "trinity";
-    rev = "e71872454d26baf37ae1d12e9b04a73d64179555";
-    hash = "sha256-Zy+4L1CuB2Ul5iF+AokDkAW1wheDzoCTNkvRZFGRNps=";
+    rev = "ba2360ed84a8c521d9c34af9c909315ea7c62aad";
+    hash = "sha256-lj27EtMzj+ULrAJh27rjiuL3/SzW/NRMG65l8sBi8k4=";
   };
 
   postPatch = ''
