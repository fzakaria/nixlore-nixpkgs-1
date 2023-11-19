From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luau: 0.603 -> 0.604
Date: Sun, 19 Nov 2023 01:42:45 +0000
Message-ID: <268423.patch.0cee8653518f@nixpkgs.nixlore.dev>
In-Reply-To: <268423@nixpkgs.nixlore.dev>
References: <268423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268423/commits/0cee8653518f82cc68047ed9ae6bad9b2ffd1390
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/luau-lang/luau/compare/0.603...0.604

Changelog: https://github.com/luau-lang/luau/releases/tag/0.604
---
 pkgs/development/interpreters/luau/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/luau/default.nix b/pkgs/development/interpreters/luau/default.nix
index bf81832f464b..5cfae97b4a55 100644
--- a/pkgs/development/interpreters/luau/default.nix
+++ b/pkgs/development/interpreters/luau/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "luau";
-  version = "0.603";
+  version = "0.604";
 
   src = fetchFromGitHub {
     owner = "luau-lang";
     repo = "luau";
     rev = version;
-    hash = "sha256-8jm58F2AQcmjy19fydGLOD5fehaaNHGqXtDPu121jmw=";
+    hash = "sha256-BXsTaNm6KGzhlVhmOW6DTA9eVvJJQGPQSpfGJrKcmY8=";
   };
 
   nativeBuildInputs = [ cmake ];
