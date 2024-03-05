From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] blender: remove unnecessary fallback for cudaPackages
Date: Tue, 05 Mar 2024 14:22:58 +0000
Message-ID: <293514.patch.3605bfff9a60@nixpkgs.nixlore.dev>
In-Reply-To: <293514@nixpkgs.nixlore.dev>
References: <293514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293514/commits/3605bfff9a6068b1c0957cf10506f9ee1e9b05b8
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s always defined.
---
 pkgs/applications/misc/blender/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index fb62ac711450..608fcd3776f8 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -12,7 +12,7 @@
   cmake,
   colladaSupport ? true,
   config,
-  cudaPackages ? { },
+  cudaPackages,
   cudaSupport ? config.cudaSupport,
   dbus,
   embree,
