From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mise: 2025.4.1 -> 2025.4.5
Date: Sat, 19 Apr 2025 07:12:03 +0000
Message-ID: <399985.patch.31cf0d7dfd36@nixpkgs.nixlore.dev>
In-Reply-To: <399985@nixpkgs.nixlore.dev>
References: <399985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399985/commits/31cf0d7dfd365de726b092411dfc32c13bcb667d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mise/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index 7e1498c91c1d..c24d11865359 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -23,17 +23,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "mise";
-  version = "2025.4.1";
+  version = "2025.4.5";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     rev = "v${version}";
-    hash = "sha256-WEzf091KJbXTsyCNaz2QdiNklPZ3054jATGkl5Y+6lA=";
+    hash = "sha256-3bsrLkJDAacpGsTVqHHSPuSpkkCIsSoQk9eeXSu0Pz4=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-N04vcOJjx0GCKYXJCkQFQT4D8WWJsi62f3cdUW+4zMk=";
+  cargoHash = "sha256-NW3B/CBSH4NXFWxapmFfJ+SgLcpmuQ9hgVvKdM9S5pE=";
 
   nativeBuildInputs = [
     installShellFiles
