From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] csharp-ls: 0.14.0 -> 0.15.0
Date: Fri, 16 Aug 2024 06:29:20 +0000
Message-ID: <335038.patch.d46f91b13d9b@nixpkgs.nixlore.dev>
In-Reply-To: <335038@nixpkgs.nixlore.dev>
References: <335038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335038/commits/d46f91b13d9bdc3d82546d76b1983193bb1536eb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/razzmatazz/csharp-language-server/compare/0.14.0...0.15.0

Changelog:
https://github.com/razzmatazz/csharp-language-server/releases/tag/0.15.0
---
 pkgs/by-name/cs/csharp-ls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cs/csharp-ls/package.nix b/pkgs/by-name/cs/csharp-ls/package.nix
index 398a0f20f4a4..75ad3c6aaf13 100644
--- a/pkgs/by-name/cs/csharp-ls/package.nix
+++ b/pkgs/by-name/cs/csharp-ls/package.nix
@@ -10,9 +10,9 @@ in
 
 buildDotnetGlobalTool rec {
   pname = "csharp-ls";
-  version = "0.14.0";
+  version = "0.15.0";
 
-  nugetHash = "sha256-agcx7VPIqGhl3NzdGLPwXYJsRuvSjL4SdbNg9vFjIh4=";
+  nugetHash = "sha256-Fp1D2z4x2e85z4IO4xQentS7dbqhFT3e/BPZm0d5L5M=";
 
   dotnet-sdk = sdk_8_0;
   dotnet-runtime = sdk_8_0;
