From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvmPackages_git: 21.0.0-unstable-2025-05-18 -> 21.0.0-unstable-2025-05-25
Date: Fri, 30 May 2025 23:15:52 +0000
Message-ID: <412510.patch.b6a6b9b61101@nixpkgs.nixlore.dev>
In-Reply-To: <412510@nixpkgs.nixlore.dev>
References: <412510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412510/commits/b6a6b9b6110194dd11ff082f2afd82148fadeceb
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c579bdd6d57b214c6b89c46b5b15e22b83ca7f9e)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index fa675b23f1e3..0b04e572e881 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -33,9 +33,9 @@ let
     "19.1.7".officialRelease.sha256 = "sha256-cZAB5vZjeTsXt9QHbP5xluWNQnAHByHtHnAhVDV0E6I=";
     "20.1.5".officialRelease.sha256 = "sha256-WKfY+VvAsZEEc0xYgF6+MsXDXZz7haMU6bxqmUpaHuQ=";
     "21.0.0-git".gitRelease = {
-      rev = "3d0c616ce30cdc3d9c26dda8fdc608a6c85f00a6";
-      rev-version = "21.0.0-unstable-2025-05-18";
-      sha256 = "sha256-5tfGng/urJNSqlFy5sxIYsR5brtf2ZlL5tssGD6Oef8=";
+      rev = "0004c37c1cd55c461bbf24b83165d11f49be1397";
+      rev-version = "21.0.0-unstable-2025-05-25";
+      sha256 = "sha256-n8WFnYNb46kK7MEh7XF/Psdbn+KJQFKs/LQBZxCklY4=";
     };
   } // llvmVersions;
 
