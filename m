From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] CODEOWNERS: add corngood to dotnet paths
Date: Mon, 24 Jun 2024 21:09:33 +0000
Message-ID: <322266.patch.a90e61f9c576@nixpkgs.nixlore.dev>
In-Reply-To: <322266@nixpkgs.nixlore.dev>
References: <322266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322266/commits/a90e61f9c576c1af97283bfcdf9bfde3aea37f53
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index ad3db4064836..43d4d0e6b64d 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -313,10 +313,10 @@ nixos/modules/services/misc/forgejo.nix @adamcstephens @bendlas @emilylange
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
