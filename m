From: "Cabia Rangris" <me+gh@cab.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] bambu-studio: 01.08.00.62 -> 01.08.01.57 (#273350)
Date: Sat, 24 Feb 2024 17:56:14 +0000
Message-ID: <291203.patch.0d9aa38dbef1@nixpkgs.nixlore.dev>
In-Reply-To: <291203@nixpkgs.nixlore.dev>
References: <291203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291203/commits/0d9aa38dbef1ba14ce0a78522340955d70158ca4
X-GitHub-Login: sephalon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 33f23ce7ed30ae69a531200d07112abd46b983c1)
---
 pkgs/applications/misc/bambu-studio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/bambu-studio/default.nix b/pkgs/applications/misc/bambu-studio/default.nix
index fc6acd3d177d..77a6375b1979 100644
--- a/pkgs/applications/misc/bambu-studio/default.nix
+++ b/pkgs/applications/misc/bambu-studio/default.nix
@@ -57,13 +57,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "bambu-studio";
-  version = "01.08.00.62";
+  version = "01.08.01.57";
 
   src = fetchFromGitHub {
     owner = "bambulab";
     repo = "BambuStudio";
     rev = "v${version}";
-    hash = "sha256-Rb8YNf+ZQ8+9jAP/ZLze0PfY/liE7Rr2bJX33AENsbg=";
+    hash = "sha256-15Eq+ylQK+xlxG7cg6xoCPb+zJ66qqwQIKd1zA13I5o=";
   };
 
   nativeBuildInputs = [
