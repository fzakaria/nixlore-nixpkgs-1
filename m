From: "jfvillablanca" <31008330+jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] gh: 2.59.0 -> 2.60.0
Date: Tue, 26 Nov 2024 21:48:27 +0000
Message-ID: <359431.patch.c22425b3c62e@nixpkgs.nixlore.dev>
In-Reply-To: <359431@nixpkgs.nixlore.dev>
References: <359431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359431/commits/c22425b3c62e90bb6c5cf4f3b2b1ea5cae9ca080
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cli/cli/releases/tag/v2.60.0
(cherry picked from commit df6fd680892fafdabe748fe1383abfe82047da0b)
---
 pkgs/applications/version-management/gh/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/gh/default.nix b/pkgs/applications/version-management/gh/default.nix
index 746c8d40a393..83781ea1cfcf 100644
--- a/pkgs/applications/version-management/gh/default.nix
+++ b/pkgs/applications/version-management/gh/default.nix
@@ -10,16 +10,16 @@
 
 buildGoModule rec {
   pname = "gh";
-  version = "2.59.0";
+  version = "2.60.0";
 
   src = fetchFromGitHub {
     owner = "cli";
     repo = "cli";
     rev = "refs/tags/v${version}";
-    hash = "sha256-QOc99KmcGk9b9uy1/y1FSe0zYE1q0g06k7niqtsMDmY=";
+    hash = "sha256-Tvyf58f/9bOUiUAG6R9nhOerZh5Yt3LyKx88oF3s0jI=";
   };
 
-  vendorHash = "sha256-Mje0IbvRj6pmOe8s8PX87ntPE+ZZeciLyOP6fmv7PmI=";
+  vendorHash = "sha256-nwGmYFWyAr34F4rmqFC3cK+fbUq6LRaqXhekx4Ab5sE=";
 
   nativeBuildInputs = [ installShellFiles ];
 
