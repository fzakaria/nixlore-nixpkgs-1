From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] kubescape: 3.0.25 -> 3.0.35
Date: Mon, 07 Jul 2025 11:09:27 +0000
Message-ID: <423172.patch.f8ce5abdb027@nixpkgs.nixlore.dev>
In-Reply-To: <423172@nixpkgs.nixlore.dev>
References: <423172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423172/commits/f8ce5abdb0275f1a41a1ae63d6c5738e65bd9ca5
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kubescape/kubescape/compare/refs/tags/v3.0.25...refs/tags/v3.0.35

Changelog: https://github.com/kubescape/kubescape/releases/tag/v3.0.35
---
 pkgs/by-name/ku/kubescape/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubescape/package.nix b/pkgs/by-name/ku/kubescape/package.nix
index 39a5a0cb6d86..f0990bd60f52 100644
--- a/pkgs/by-name/ku/kubescape/package.nix
+++ b/pkgs/by-name/ku/kubescape/package.nix
@@ -9,20 +9,20 @@
 
 buildGoModule rec {
   pname = "kubescape";
-  version = "3.0.25";
+  version = "3.0.35";
 
   src = fetchFromGitHub {
     owner = "kubescape";
     repo = "kubescape";
     tag = "v${version}";
-    hash = "sha256-1KwFa0FixlzgRd2hSUj/ODf0SJKxZ496/xg374uV4fI=";
+    hash = "sha256-in+IURIUpHx5U0FeO0nCYF2/rsroHszUzXb/TThoFEI=";
     fetchSubmodules = true;
   };
   patches = [
     ./no_remote_version_check.patch
   ];
   proxyVendor = true;
-  vendorHash = "sha256-GL5V3f2hiTzNDhBKyvyT8BlbRCaPSJXLy/+xiYjhsvw=";
+  vendorHash = "sha256-HDiSkj6GYDzQoLZWLQHH64GmYr9k9SSTaGNHJBNaeGU=";
 
   subPackages = [ "." ];
 
