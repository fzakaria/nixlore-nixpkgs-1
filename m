From: "Tyler Benster" <tbenst@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] cudatoolkit: add NVIDIA license
Date: Tue, 17 Oct 2023 21:14:48 +0000
Message-ID: <261720.patch.f1c4730108ff@nixpkgs.nixlore.dev>
In-Reply-To: <261720@nixpkgs.nixlore.dev>
References: <261720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261720/commits/f1c4730108ff684eaa7f50d55e1f4a200a60cab1
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/cudatoolkit/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
index 1f934ef5d460..681549fa62db 100644
--- a/pkgs/development/compilers/cudatoolkit/common.nix
+++ b/pkgs/development/compilers/cudatoolkit/common.nix
@@ -361,7 +361,7 @@ backendStdenv.mkDerivation rec {
     description = "A compiler for NVIDIA GPUs, math libraries, and tools";
     homepage = "https://developer.nvidia.com/cuda-toolkit";
     platforms = [ "x86_64-linux" ];
-    license = licenses.unfree;
+    license = licenses.nvidiaCuda;
     maintainers = teams.cuda.members;
   };
 }
