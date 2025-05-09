From: "Athyfr" <athyfr@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpupad: 2.5.5 -> 2.6.1, fix Vulkan crash
Date: Fri, 09 May 2025 16:08:16 +0000
Message-ID: <405633.patch.244158a0e96c@nixpkgs.nixlore.dev>
In-Reply-To: <405633@nixpkgs.nixlore.dev>
References: <405633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405633/commits/244158a0e96cb44eeea76fcd1af2174d7317452e
X-GitHub-Login: athyfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpupad/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpupad/package.nix b/pkgs/by-name/gp/gpupad/package.nix
index 629f2a5e1a53..59b8011623c5 100644
--- a/pkgs/by-name/gp/gpupad/package.nix
+++ b/pkgs/by-name/gp/gpupad/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpupad";
-  version = "2.5.5";
+  version = "2.6.1";
 
   src = fetchFromGitHub {
     owner = "houmain";
     repo = "gpupad";
     tag = finalAttrs.version;
-    hash = "sha256-ajT4mctCfNJVUfhVsHzEoz2M9HjMJ6uNgf1hieDjhtY=";
+    hash = "sha256-U2qLMIEss7WWHjfV9HbbSd1MBCcSsuToe8r+mIZ0xXg=";
     fetchSubmodules = true;
   };
 
