From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p7zip: 17.05 -> 17.06
Date: Thu, 09 Jan 2025 11:11:48 +0000
Message-ID: <372339.patch.997cd5cc65ed@nixpkgs.nixlore.dev>
In-Reply-To: <372339@nixpkgs.nixlore.dev>
References: <372339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372339/commits/997cd5cc65eddc46654720cce650f57e31aff6f4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/p7zip-project/p7zip/compare/v17.05...v17.06
(cherry picked from commit e9eac46327999f0ff5f22eec5a8501550fde5527)
---
 pkgs/tools/archivers/p7zip/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/archivers/p7zip/default.nix b/pkgs/tools/archivers/p7zip/default.nix
index 7faa76e01ee8..4dc99c56b0a0 100644
--- a/pkgs/tools/archivers/p7zip/default.nix
+++ b/pkgs/tools/archivers/p7zip/default.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "p7zip";
-  version = "17.05";
+  version = "17.06";
 
   src = fetchFromGitHub {
     owner = "p7zip-project";
@@ -15,8 +15,8 @@ stdenv.mkDerivation (finalAttrs: {
     rev = "v${finalAttrs.version}";
     sha256 =
       {
-        free = "sha256-5r7M9BVcAryZNTkqJ/BfHnSSWov1PwoZhUnLBwEbJoA=";
-        unfree = "sha256-z3qXgv/TkNRbb85Ew1OcJNxoyssfzHShc0b0/4NZOb0=";
+        free = "sha256-NHlacZFal4xMYyFMshibeAw86cS1RXXyXweXKFHQAT8=";
+        unfree = "sha256-kSJHgnuUxO9DJwSOE1hffp9PfU39V+VE87I3CpeRGiY=";
       }
       .${if enableUnfree then "unfree" else "free"};
     # remove the unRAR related code from the src drv
