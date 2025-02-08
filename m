From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uncover: 1.0.9 -> 1.0.10
Date: Sat, 08 Feb 2025 14:10:58 +0000
Message-ID: <380375.patch.ce5d31e5106f@nixpkgs.nixlore.dev>
In-Reply-To: <380375@nixpkgs.nixlore.dev>
References: <380375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380375/commits/ce5d31e5106fa2e84b7f9493e1cbf2d3dece574d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/projectdiscovery/uncover/compare/refs/tags/v1.0.9...v1.0.10

Changelog: https://github.com/projectdiscovery/uncover/releases/tag/v1.0.10
---
 pkgs/by-name/un/uncover/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/uncover/package.nix b/pkgs/by-name/un/uncover/package.nix
index 1b16fc3c8334..d672e02ee93f 100644
--- a/pkgs/by-name/un/uncover/package.nix
+++ b/pkgs/by-name/un/uncover/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "uncover";
-  version = "1.0.9";
+  version = "1.0.10";
 
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "uncover";
     tag = "v${version}";
-    hash = "sha256-avGbawIeh7ZUtacRLo/tLz4D6U7JAlu9BXDYu/xvoa0=";
+    hash = "sha256-q8ecgTY2uDo4O+/CqK9aYnYb4oArDIvga9C/tG9IooE=";
   };
 
-  vendorHash = "sha256-93iXho+WCQyhw9DoLgo9ZKiPrd88D2ibgp1M9uP7bUU=";
+  vendorHash = "sha256-Pm3CFHdp0VHZ5tRrjnpXXaIwQFu7EXyVgo/K9OOqHBI=";
 
   subPackages = [ "cmd/uncover" ];
 
