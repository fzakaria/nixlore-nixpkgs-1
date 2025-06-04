From: "Thomas Laich" <thomaslaich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] csharpier: 0.30.6 -> 1.0.2
Date: Wed, 04 Jun 2025 09:52:08 +0000
Message-ID: <413857.patch.77a4a3f25f59@nixpkgs.nixlore.dev>
In-Reply-To: <413857@nixpkgs.nixlore.dev>
References: <413857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413857/commits/77a4a3f25f59b2a8a75507f888945aad690b310c
X-GitHub-Login: thomaslaich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csharpier/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cs/csharpier/package.nix b/pkgs/by-name/cs/csharpier/package.nix
index abab133cf716..8462fb6749a3 100644
--- a/pkgs/by-name/cs/csharpier/package.nix
+++ b/pkgs/by-name/cs/csharpier/package.nix
@@ -2,10 +2,10 @@
 
 buildDotnetGlobalTool {
   pname = "csharpier";
-  version = "0.30.6";
-  executables = "dotnet-csharpier";
+  version = "1.0.2";
+  executables = "csharpier";
 
-  nugetHash = "sha256-A39F3ohTHZo8yYoyBOAUeW0bk98Za74Esz0Tx0tXgDI=";
+  nugetHash = "sha256-FPcdTWhdIhl0MgOsWcCzgzLyHFyz0szLYQUBUFoe3Cs=";
 
   meta = with lib; {
     description = "Opinionated code formatter for C#";
