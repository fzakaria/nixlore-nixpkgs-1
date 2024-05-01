From: "Thomas Laich" <thomaslaich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CSharpier 0.27.2 -> 0.28.2
Date: Wed, 01 May 2024 09:11:46 +0000
Message-ID: <308219.patch.5351d0a5cbfe@nixpkgs.nixlore.dev>
In-Reply-To: <308219@nixpkgs.nixlore.dev>
References: <308219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308219/commits/5351d0a5cbfe349158cb6f50f1f862376ab36050
X-GitHub-Login: thomaslaich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csharpier/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cs/csharpier/package.nix b/pkgs/by-name/cs/csharpier/package.nix
index cfebb97f03ad..1be70bd225c9 100644
--- a/pkgs/by-name/cs/csharpier/package.nix
+++ b/pkgs/by-name/cs/csharpier/package.nix
@@ -2,10 +2,10 @@
 
 buildDotnetGlobalTool {
   pname = "csharpier";
-  version = "0.27.2";
+  version = "0.28.2";
   executables = "dotnet-csharpier";
 
-  nugetSha256 = "sha256-P4v4h09FuisIry9B/6batrG0CpLqnrkxnlk1yEd1JbY=";
+  nugetSha256 = "sha256-fXyE25niM80pPXCLC80Hm9XEHGUMx0XZOMxdVoA0h18=";
 
   meta = with lib; {
     description = "An opinionated code formatter for C#";
