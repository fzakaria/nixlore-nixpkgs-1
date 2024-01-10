From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] checkpointBuildTools.mkCheckpointedBuild: update deprecation warning
Date: Wed, 10 Jan 2024 02:55:58 +0000
Message-ID: <279953.patch.a3b90e768b8d@nixpkgs.nixlore.dev>
In-Reply-To: <279953@nixpkgs.nixlore.dev>
References: <279953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279953/commits/a3b90e768b8d43e0efb9cc227153d55609c65999
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 pkgs/build-support/checkpoint-build.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/checkpoint-build.nix b/pkgs/build-support/checkpoint-build.nix
index c9bee45005a1..cc70eddd7ba3 100644
--- a/pkgs/build-support/checkpoint-build.nix
+++ b/pkgs/build-support/checkpoint-build.nix
@@ -85,6 +85,6 @@ rec {
   });
 
   mkCheckpointedBuild = lib.warn
-    "`mkCheckpointedBuild` is deprecated, use `mkCheckpointBuild` instead!"
+    "`mkCheckpointedBuild` is deprecated; use `mkCheckpointBuild` instead."
     mkCheckpointBuild;
 }
