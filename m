From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlvncc: unstable-2023-01-05 -> unstable-2024-11-24
Date: Wed, 27 Nov 2024 15:24:12 +0000
Message-ID: <359599.patch.dd0c4f01cc0a@nixpkgs.nixlore.dev>
In-Reply-To: <359599@nixpkgs.nixlore.dev>
References: <359599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359599/commits/dd0c4f01cc0a5103b2f9de2a74cf0e93fc6e75d8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/any1/wlvncc/compare/2b9a886edd38204ef36e9f9f65dd32aaa3784530...0489e29fba374a08be8ba4a64d492a3c74018f41
(cherry picked from commit 9d34f3ceb56e49b69df16afffd0384caa2b4e31e)
---
 pkgs/by-name/wl/wlvncc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wl/wlvncc/package.nix b/pkgs/by-name/wl/wlvncc/package.nix
index 09aea24344fd..0e0e64a658d2 100644
--- a/pkgs/by-name/wl/wlvncc/package.nix
+++ b/pkgs/by-name/wl/wlvncc/package.nix
@@ -24,13 +24,13 @@
 }:
 stdenv.mkDerivation {
   pname = "wlvncc";
-  version = "unstable-2023-01-05";
+  version = "unstable-2024-11-23";
 
   src = fetchFromGitHub {
     owner = "any1";
     repo = "wlvncc";
-    rev = "2b9a886edd38204ef36e9f9f65dd32aaa3784530";
-    hash = "sha256-0HbZEtDaLjr966RS+2GHc7N4nsivPIv57T/+AJliwUI=";
+    rev = "0489e29fba374a08be8ba4a64d492a3c74018f41";
+    hash = "sha256-jFP4O6zo1fYULOVX9+nuTNAy4NuBKsDKOy+WUQRUjdI=";
   };
 
   nativeBuildInputs = [
