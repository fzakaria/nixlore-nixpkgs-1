From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] spirv-llvm-translator: 14.0.0+unstable-2024-07-15 -> 14.0.0+unstable-2025-01-28
Date: Fri, 21 Mar 2025 02:13:25 +0000
Message-ID: <391718.patch.d57df9d4baee@nixpkgs.nixlore.dev>
In-Reply-To: <391718@nixpkgs.nixlore.dev>
References: <391718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391718/commits/d57df9d4baee0e72edeeb5ffd5c25c80bd9227bf
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spirv-llvm-translator/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spirv-llvm-translator/package.nix b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
index 47b9544ee475..ab8f2b250df9 100644
--- a/pkgs/by-name/sp/spirv-llvm-translator/package.nix
+++ b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
@@ -49,9 +49,9 @@ let
       }
     else if llvmMajor == "14" then
       {
-        version = "14.0.0+unstable-2024-07-15";
-        rev = "2823e7052b7999c10fff63bc8089e5aa205716f4";
-        hash = "sha256-8/4B74hYge6WiH7PzRGEgE3W7f9IkQ4VMmfkWKYA/l4=";
+        version = "14.0.0+unstable-2025-01-28";
+        rev = "9df26b6af308cb834a4013deb8094f386f29accd";
+        hash = "sha256-8VRQwXFbLcYgHtWKs73yuTsy2kkCgYgPqD+W/GPy1BM=";
       }
     else if llvmMajor == "11" then
       {
