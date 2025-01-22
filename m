From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] apko: 0.22.7 -> 0.23.0
Date: Wed, 22 Jan 2025 12:38:36 +0000
Message-ID: <375814.patch.3670cc264ceb@nixpkgs.nixlore.dev>
In-Reply-To: <375814@nixpkgs.nixlore.dev>
References: <375814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375814/commits/3670cc264ceb8f775319884e475f3d152ff7ae3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/chainguard-dev/apko/releases/tag/v0.23.0

diff: https://github.com/chainguard-dev/apko/compare/refs/tags/v0.22.7...v0.23.0
---
 pkgs/development/tools/apko/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/apko/default.nix b/pkgs/development/tools/apko/default.nix
index 0fcb7ee27fa0..76de930f7fc2 100644
--- a/pkgs/development/tools/apko/default.nix
+++ b/pkgs/development/tools/apko/default.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "apko";
-  version = "0.22.7";
+  version = "0.23.0";
 
   src = fetchFromGitHub {
     owner = "chainguard-dev";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-Xa6chNRTiI0RiDRPOi0nqsjfC9aVrzYRYZSo8seA7JE=";
+    hash = "sha256-LpZHJoeQDWebeQSi3B8jevKoIjgN4mou1OJRmlf6NwI=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
