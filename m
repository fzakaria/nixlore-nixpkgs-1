From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microcode-intel: 20240813 -> 20240910
Date: Tue, 10 Sep 2024 21:27:17 +0000
Message-ID: <341102.patch.afa916b1913d@nixpkgs.nixlore.dev>
In-Reply-To: <341102@nixpkgs.nixlore.dev>
References: <341102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341102/commits/afa916b1913d65ff92c919b9e059b2e5cc9a0f86
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/intel/Intel-Linux-Processor-Microcode-Data-Files/blob/fbfe741896c55b36fcbf0560a68be96286103556/releasenote.md

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit d14c5f66fc3700834eecb234ea28e02b685d8b63)
---
 pkgs/os-specific/linux/microcode/intel.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/microcode/intel.nix b/pkgs/os-specific/linux/microcode/intel.nix
index 4fb04d4fc2d5..4d3d1f076be7 100644
--- a/pkgs/os-specific/linux/microcode/intel.nix
+++ b/pkgs/os-specific/linux/microcode/intel.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "microcode-intel";
-  version = "20240813";
+  version = "20240910";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "Intel-Linux-Processor-Microcode-Data-Files";
     rev = "microcode-${version}";
-    hash = "sha256-O2UWa04MnU9ndzvWy8fruOTm85PexEd+i1McQNz6uFE=";
+    hash = "sha256-cn0qK81dwbamh5PBlPuC9KtDWyT2NwSxDD0XlCRAv6s=";
   };
 
   nativeBuildInputs = [ iucode-tool libarchive ];
