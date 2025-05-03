From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azurehound: 2.4.0 -> 2.4.1
Date: Sat, 03 May 2025 10:45:53 +0000
Message-ID: <403877.patch.31dea11dcb8e@nixpkgs.nixlore.dev>
In-Reply-To: <403877@nixpkgs.nixlore.dev>
References: <403877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403877/commits/31dea11dcb8ef5c54f3dac1b66e9859b6d6dd86e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SpecterOps/AzureHound/compare/refs/tags/v2.4.0...refs/tags/v2.4.1

Changelog: https://github.com/SpecterOps/AzureHound/releases/tag/v2.4.1
---
 pkgs/by-name/az/azurehound/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azurehound/package.nix b/pkgs/by-name/az/azurehound/package.nix
index 04009b40af28..4f33e7fff921 100644
--- a/pkgs/by-name/az/azurehound/package.nix
+++ b/pkgs/by-name/az/azurehound/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "azurehound";
-  version = "2.4.0";
+  version = "2.4.1";
 
   src = fetchFromGitHub {
     owner = "SpecterOps";
     repo = "AzureHound";
     tag = "v${version}";
-    hash = "sha256-FGLca0586oxvbdi9UsWQfXXx4l5Ap3CpM+xxQ/EM5+A=";
+    hash = "sha256-hLIXgb0LJs5INB23V3m33OViANarJodbwZewdx91css=";
   };
 
   vendorHash = "sha256-FG3207OTzkMEoSvQsTH7Ky9T3ur7glG7k0ERfd12SO0=";
