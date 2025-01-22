From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] apko: 0.23.0 -> 0.24.0
Date: Wed, 22 Jan 2025 12:38:37 +0000
Message-ID: <375814.patch.1f51bfe96362@nixpkgs.nixlore.dev>
In-Reply-To: <375814@nixpkgs.nixlore.dev>
References: <375814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375814/commits/1f51bfe96362ecefd4d5c467616923fed856f073
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/chainguard-dev/apko/releases/tag/v0.24.0

diff: https://github.com/chainguard-dev/apko/compare/refs/tags/v0.23.0...v0.24.0
---
 pkgs/development/tools/apko/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/apko/default.nix b/pkgs/development/tools/apko/default.nix
index 76de930f7fc2..e170bed87bda 100644
--- a/pkgs/development/tools/apko/default.nix
+++ b/pkgs/development/tools/apko/default.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "apko";
-  version = "0.23.0";
+  version = "0.24.0";
 
   src = fetchFromGitHub {
     owner = "chainguard-dev";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-LpZHJoeQDWebeQSi3B8jevKoIjgN4mou1OJRmlf6NwI=";
+    hash = "sha256-yY2wQ4UhW95bpLxtNIsn2A1sANh6zSWv8iCqmU64fAg=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
