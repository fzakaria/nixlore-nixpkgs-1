From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apko: 0.22.5 -> 0.22.6
Date: Tue, 07 Jan 2025 03:08:41 +0000
Message-ID: <371663.patch.3e0e73c8b5f7@nixpkgs.nixlore.dev>
In-Reply-To: <371663@nixpkgs.nixlore.dev>
References: <371663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371663/commits/3e0e73c8b5f7196000d739666d6cec8bc21f2f6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/chainguard-dev/apko/releases/tag/v0.22.6

diff: https://github.com/chainguard-dev/apko/compare/v0.22.5...v0.22.6
---
 pkgs/development/tools/apko/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/apko/default.nix b/pkgs/development/tools/apko/default.nix
index bed11257f799..1d3f7403c692 100644
--- a/pkgs/development/tools/apko/default.nix
+++ b/pkgs/development/tools/apko/default.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "apko";
-  version = "0.22.5";
+  version = "0.22.6";
 
   src = fetchFromGitHub {
     owner = "chainguard-dev";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-4jjEF+7e3GsXfhrx1E482HvFEoLMRNI54by155IDenI=";
+    tag = "v${version}";
+    hash = "sha256-vk8/GOWhYbqH6yOyOSVghRQjGQrXxL/QoT0PZSedl2Q=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -25,7 +25,7 @@ buildGoModule rec {
       find "$out" -name .git -print0 | xargs -0 rm -rf
     '';
   };
-  vendorHash = "sha256-NJAQUVdIqfj3w6s7mTFYaqY7LbYk3w8ZN8IkICZ9T44=";
+  vendorHash = "sha256-wjbX8kQlp+akUB8XN3p0mGvydCMbGe2lQgwFMXXpaQI=";
 
   nativeBuildInputs = [ installShellFiles ];
 
