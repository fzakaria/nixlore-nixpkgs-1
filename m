From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] linux_xanmod_latest: 6.9.10 -> 6.9.10
Date: Tue, 08 Oct 2024 06:18:06 +0000
Message-ID: <347237.patch.403de0c7c00b@nixpkgs.nixlore.dev>
In-Reply-To: <347237@nixpkgs.nixlore.dev>
References: <347237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347237/commits/403de0c7c00be9bb67417a3f7afb99e4dfa5349a
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(The commit title is wrong but kept for continuity.)

(cherry picked from commit a371dc4593c22cb633e7475cb423375856892ab2)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 1120f6336008..ba171131faf7 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -12,8 +12,8 @@ let
   };
 
   mainVariant = {
-    version = "6.10.10";
-    hash = "sha256-abxhlF0zmY9WvcQ+FnkR5fNMvrw+oTCIMaCs8DFJ+oA=";
+    version = "6.10.11";
+    hash = "sha256-FDWFpiN0VvzdXcS3nZHm1HFgASazNX5+pL/8UJ3hkI8=";
     variant = "main";
   };
 
