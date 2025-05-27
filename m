From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] projectm-sdl-cpp: 0-unstable-2025-03-17 -> 0-unstable-2025-05-20
Date: Tue, 27 May 2025 07:34:16 +0000
Message-ID: <411322.patch.1a2e077c773a@nixpkgs.nixlore.dev>
In-Reply-To: <411322@nixpkgs.nixlore.dev>
References: <411322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411322/commits/1a2e077c773ab8f214884da50bdd7b53eae9472b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/projectm-sdl-cpp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/projectm-sdl-cpp/package.nix b/pkgs/by-name/pr/projectm-sdl-cpp/package.nix
index e7d9679e20cc..374ae12bcfdd 100644
--- a/pkgs/by-name/pr/projectm-sdl-cpp/package.nix
+++ b/pkgs/by-name/pr/projectm-sdl-cpp/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation {
   pname = "projectm-sdl-cpp";
-  version = "0-unstable-2025-03-17";
+  version = "0-unstable-2025-05-20";
 
   src = fetchFromGitHub {
     owner = "projectM-visualizer";
     repo = "frontend-sdl-cpp";
-    rev = "080e48b303fe9d7eebaba6d266ddef0543bba0d3";
-    hash = "sha256-5thnZhw22U2IVn6VNDEIw1fEaTnTwJv8pkgAdWdrHu8=";
+    rev = "85dfdda3dcb139c7e1eb47fd5e4723114e4fb86b";
+    hash = "sha256-FHOncC6fhs1CPNMBGtA+QB+NHVn4QlF2Qn9NJb5j3p8=";
     fetchSubmodules = true;
   };
 
