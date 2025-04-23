From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] apko: 0.26.1 -> 0.27.0
Date: Wed, 23 Apr 2025 08:39:56 +0000
Message-ID: <401065.patch.2f9fef8cebbf@nixpkgs.nixlore.dev>
In-Reply-To: <401065@nixpkgs.nixlore.dev>
References: <401065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401065/commits/2f9fef8cebbfe2cde8c54eed57cb8c455c05c554
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/chainguard-dev/apko/releases/tag/v0.27.0

diff: https://github.com/chainguard-dev/apko/compare/v0.26.1...v0.27.0
---
 pkgs/development/tools/apko/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/apko/default.nix b/pkgs/development/tools/apko/default.nix
index a4c58934837a..6cf5e6115446 100644
--- a/pkgs/development/tools/apko/default.nix
+++ b/pkgs/development/tools/apko/default.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "apko";
-  version = "0.26.1";
+  version = "0.27.0";
 
   src = fetchFromGitHub {
     owner = "chainguard-dev";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-7OMb28gg6rBvNbNIKfUui+PlDHwlyV7Ku28qFZISd3E=";
+    hash = "sha256-FJ0nJnC9Vp8/0XrJJB9vbU+A1MwobkH3WukcehwZVB0=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
