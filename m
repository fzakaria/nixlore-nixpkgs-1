From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 21.0.0-unstable-2025-06-15 -> 21.0.0-unstable-2025-06-22
Date: Mon, 23 Jun 2025 01:53:46 +0000
Message-ID: <419144.patch.838247420c99@nixpkgs.nixlore.dev>
In-Reply-To: <419144@nixpkgs.nixlore.dev>
References: <419144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419144/commits/838247420c999f1d11f9e3c53cbd2e7565a0e1af
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 2ae34f202fd1..41500bcba153 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -33,9 +33,9 @@ let
     "19.1.7".officialRelease.sha256 = "sha256-cZAB5vZjeTsXt9QHbP5xluWNQnAHByHtHnAhVDV0E6I=";
     "20.1.6".officialRelease.sha256 = "sha256-PfCzECiCM+k0hHqEUSr1TSpnII5nqIxg+Z8ICjmMj0Y=";
     "21.0.0-git".gitRelease = {
-      rev = "9adde28df784f5c0cc960bdabd413ac131a5852e";
-      rev-version = "21.0.0-unstable-2025-06-15";
-      sha256 = "sha256-8HrUSKL3vOd/Jg9svso9ChCr4tvlGOliyGfi18oZLDY=";
+      rev = "f9fce4975bbad835deba6e639c21a62154dd8c14";
+      rev-version = "21.0.0-unstable-2025-06-22";
+      sha256 = "sha256-Xu9RD6R6tQDZ0kaSD7N0GTp1TcUV6BK12fobK0qPkIw=";
     };
   } // llvmVersions;
 
