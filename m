From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] opentofu: 1.7.0-alpha1 -> 1.7.0-beta1
Date: Fri, 17 May 2024 15:54:21 +0000
Message-ID: <312467.patch.d8f73b102ab4@nixpkgs.nixlore.dev>
In-Reply-To: <312467@nixpkgs.nixlore.dev>
References: <312467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312467/commits/d8f73b102ab4b8b0866797bb4e43dcf734eb9aa3
X-GitHub-Login: crftbt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/opentofu/opentofu/compare/v1.7.0-alpha1...v1.7.0-beta1

Changelog: https://github.com/opentofu/opentofu/blob/v1.7.0-beta1/CHANGELOG.md
(cherry picked from commit 5105b4bcbc68e42357ae01796af15ad00c1768fd)
---
 pkgs/applications/networking/cluster/opentofu/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/opentofu/default.nix b/pkgs/applications/networking/cluster/opentofu/default.nix
index 7e7c3ba4831a..c3f87d6e6ac7 100644
--- a/pkgs/applications/networking/cluster/opentofu/default.nix
+++ b/pkgs/applications/networking/cluster/opentofu/default.nix
@@ -14,16 +14,16 @@
 let
   package =  buildGoModule rec {
     pname = "opentofu";
-    version = "1.7.0-alpha1";
+    version = "1.7.0-beta1";
 
     src = fetchFromGitHub {
       owner = "opentofu";
       repo = "opentofu";
       rev = "v${version}";
-      hash = "sha256-tg3RsYWTvAL5sVMPHCwzTHe8EipdS3QdYmv6Jah1M1o=";
+      hash = "sha256-PSAHQv8po5bdWiHVpnnyqk8nRVBxa8EvETjZeYzl/pE=";
     };
 
-    vendorHash = "sha256-N9csHGxUg8y+PshjPzEFOsdGF1cZch5UW3ISofQX9oE=";
+    vendorHash = "sha256-hMdYC/nn3hk8GUfG6/Pp4ajwKA+Uc+kCeKROimDZZ9Q=";
     ldflags = [ "-s" "-w" "-X" "github.com/opentofu/opentofu/version.dev=no" ];
 
     postConfigure = ''
