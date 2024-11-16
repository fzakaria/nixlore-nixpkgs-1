From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] riffdiff: 3.3.6 -> 3.3.7
Date: Sat, 16 Nov 2024 15:02:15 +0000
Message-ID: <356476.patch.3b0bf6cb9110@nixpkgs.nixlore.dev>
In-Reply-To: <356476@nixpkgs.nixlore.dev>
References: <356476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356476/commits/3b0bf6cb9110b803c938ab79f37bcce96ed31a9f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/walles/riff/releases/tag/3.3.7
Diff: https://github.com/walles/riff/compare/3.3.6...3.3.7
(cherry picked from commit b2ed0f2cb9612cdad710d713587583427e153f8c)
---
 pkgs/by-name/ri/riffdiff/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/riffdiff/package.nix b/pkgs/by-name/ri/riffdiff/package.nix
index eecc8e3e57b0..cd7f29d108e8 100644
--- a/pkgs/by-name/ri/riffdiff/package.nix
+++ b/pkgs/by-name/ri/riffdiff/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "riffdiff";
-  version = "3.3.6";
+  version = "3.3.7";
 
   src = fetchFromGitHub {
     owner = "walles";
     repo = "riff";
     rev = "refs/tags/${version}";
-    hash = "sha256-qXFSO2VIPaGnB+5Wp/u0FTcKnpcMLxW6uNykKL681lU=";
+    hash = "sha256-PlE94OikRabxSr+23903nveXXa0DqqQmGgUJJfSZg1M=";
   };
 
-  cargoHash = "sha256-i6/wa2/ogyLwLBdIXqTYdJX9+SFf+p7Zm2j2Q3mje6w=";
+  cargoHash = "sha256-ZDlhU6izva0lPi66Gv0fjpLcGiBBo/Ym6FizBhqmcuQ=";
 
   passthru = {
     tests.version = testers.testVersion { package = riffdiff; };
