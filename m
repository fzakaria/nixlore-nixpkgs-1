From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ima-evm-utils: 1.6 -> 1.6.1
Date: Thu, 29 Aug 2024 22:41:28 +0000
Message-ID: <338275.patch.2fe28c64c8db@nixpkgs.nixlore.dev>
In-Reply-To: <338275@nixpkgs.nixlore.dev>
References: <338275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338275/commits/2fe28c64c8db847dfc9c7ead8397e3d6c0c5e629
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/linux-integrity/ima-evm-utils/compare/v1.6...v1.6.1
---
 pkgs/os-specific/linux/ima-evm-utils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/ima-evm-utils/default.nix b/pkgs/os-specific/linux/ima-evm-utils/default.nix
index e17a6db1936b..2847c837b152 100644
--- a/pkgs/os-specific/linux/ima-evm-utils/default.nix
+++ b/pkgs/os-specific/linux/ima-evm-utils/default.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ima-evm-utils";
-  version = "1.6";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "linux-integrity";
     repo = "ima-evm-utils";
     rev = "refs/tags/v${version}";
-    hash = "sha256-rS2KChYKHnaR17VKYXyb28AsWnLZ8CRoHhLOUejO8Z8=";
+    hash = "sha256-v1U03qWyzbCtK98ffqZ7mtJBjZ04pbDcudHpHuMpVi4=";
   };
 
   strictDeps = true;
