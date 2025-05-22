From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.nixpkgs-check-by-name: remove throw; no need for this
Date: Thu, 22 May 2025 23:08:32 +0000
Message-ID: <409947.patch.50f6934d89ef@nixpkgs.nixlore.dev>
In-Reply-To: <409947@nixpkgs.nixlore.dev>
References: <409947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409947/commits/50f6934d89ef2a1d64b90573a5502a5cc4b33edb
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 4927898fa0dc..7804ea23b06e 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -199,8 +199,6 @@ with pkgs;
 
   buildFHSEnv = recurseIntoAttrs (callPackages ./buildFHSEnv { });
 
-  nixpkgs-check-by-name = throw "tests.nixpkgs-check-by-name is now specified in a separate repository: https://github.com/NixOS/nixpkgs-check-by-name";
-
   auto-patchelf-hook = callPackage ./auto-patchelf-hook { };
 
   srcOnly = callPackage ../build-support/src-only/tests.nix { };
