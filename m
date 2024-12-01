From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frog-protocols: don't use pulled commit
Date: Sun, 01 Dec 2024 11:05:47 +0000
Message-ID: <360737.patch.50d4da4721cd@nixpkgs.nixlore.dev>
In-Reply-To: <360737@nixpkgs.nixlore.dev>
References: <360737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360737/commits/50d4da4721cd9abc1bab2611f27475f153ffd020
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream appears to have force pushed the previous commit away

(cherry picked from commit f86d5a84e025e599e7d40cb92e4534b24e24d79e)
---
 pkgs/by-name/fr/frog-protocols/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/frog-protocols/package.nix b/pkgs/by-name/fr/frog-protocols/package.nix
index e9bc5e87fe79..0219d0461ff5 100644
--- a/pkgs/by-name/fr/frog-protocols/package.nix
+++ b/pkgs/by-name/fr/frog-protocols/package.nix
@@ -15,8 +15,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "misyltoad";
     repo = "frog-protocols";
-    rev = "17be81da707722b4f907c5287def442351b219b0";
-    hash = "sha256-N8a+o5I7CRoONCvjMHVmPkJTVncczuFVRHEtMFzMzss=";
+    rev = "38db7e30e62a988f701a2751447e0adffd68bb3f";
+    hash = "sha256-daWGw6mRmiz6f81JkMacPipXppRxbjL6gS1VqYlfec8=";
   };
 
   nativeBuildInputs = [
