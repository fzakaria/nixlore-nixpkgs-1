From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treesheets: 0-unstable-2025-03-28 -> 0-unstable-2025-04-05
Date: Wed, 09 Apr 2025 21:38:55 +0000
Message-ID: <397500.patch.0ad325e92db3@nixpkgs.nixlore.dev>
In-Reply-To: <397500@nixpkgs.nixlore.dev>
References: <397500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397500/commits/0ad325e92db34d2b082e654bedf616c0eab0b52b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/treesheets/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/treesheets/package.nix b/pkgs/by-name/tr/treesheets/package.nix
index efec437d0b53..ba8766e6f068 100644
--- a/pkgs/by-name/tr/treesheets/package.nix
+++ b/pkgs/by-name/tr/treesheets/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "treesheets";
-  version = "0-unstable-2025-03-28";
+  version = "0-unstable-2025-04-05";
 
   src = fetchFromGitHub {
     owner = "aardappel";
     repo = "treesheets";
-    rev = "316918fd20bd1edab2f5ae8c18555537f7f9057b";
-    hash = "sha256-/z4qyISw41W1pQCrmXc9a9gCc4Unc1XM2EEFGZZLlAU=";
+    rev = "f42f3883dd98cb40d90a891d662c9ee9181089bf";
+    hash = "sha256-+wHsWAaG9UvPHiSIKy93vUpi5gWiDeGmXis+EGaQqZ0=";
   };
 
   nativeBuildInputs = [
