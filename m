From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] CODEOWNERS: add corngood to dotnet paths
Date: Fri, 05 Jul 2024 19:46:19 +0000
Message-ID: <324885.patch.d9b04d666978@nixpkgs.nixlore.dev>
In-Reply-To: <324885@nixpkgs.nixlore.dev>
References: <324885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324885/commits/d9b04d666978802a1079e2d1145c4be31dd6dd3a
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a90e61f9c576c1af97283bfcdf9bfde3aea37f53)
---
 .github/CODEOWNERS | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 4988ce06e113..af9266ac0546 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -309,10 +309,10 @@ nixos/modules/services/misc/forgejo.nix @adamcstephens @bendlas @emilylange
 pkgs/by-name/fo/forgejo/package.nix     @adamcstephens @bendlas @emilylange
 
 # Dotnet
-/pkgs/build-support/dotnet
-/pkgs/development/compilers/dotnet
-/pkgs/test/dotnet
-/doc/languages-frameworks/dotnet.section.md
+/pkgs/build-support/dotnet                  @corngood
+/pkgs/development/compilers/dotnet          @corngood
+/pkgs/test/dotnet                           @corngood
+/doc/languages-frameworks/dotnet.section.md @corngood
 
 # Node.js
 /pkgs/build-support/node/build-npm-package      @lilyinstarlight @winterqt
