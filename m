From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] xrgears: unstable-2021-06-19 -> 1.0.1-unstable-2024-07-09
Date: Tue, 18 Jun 2024 00:45:05 +0000
Message-ID: <320650.patch.f6a2e5adf176@nixpkgs.nixlore.dev>
In-Reply-To: <320650@nixpkgs.nixlore.dev>
References: <320650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320650/commits/f6a2e5adf17667f7afb192890d71f4001e8c30b1
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/xr/xrgears/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xr/xrgears/package.nix b/pkgs/by-name/xr/xrgears/package.nix
index 068ad31a9542..2d60f6aa2ec6 100644
--- a/pkgs/by-name/xr/xrgears/package.nix
+++ b/pkgs/by-name/xr/xrgears/package.nix
@@ -16,16 +16,16 @@
 , unstableGitUpdater
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "xrgears";
-  version = "unstable-2021-06-19";
+  version = "1.0.1-unstable-2024-07-09";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "monado";
     repo = "demos/xrgears";
-    rev = "6331b98e065494995c9cc4b48ccdd9d5ccaef461";
-    sha256 = "sha256-buw2beTPIWScq+3VQjUyF+uOwS6VF+mnAPHZ2eFGZjc=";
+    rev = "9cabbd34b1f60f27402a9a50fc260f77a41b835b";
+    sha256 = "sha256-9VV1zAOZKkl1zzjnsQQQOINi+T+wpbltdWpJ/d66+cM=";
   };
 
   nativeBuildInputs = [
