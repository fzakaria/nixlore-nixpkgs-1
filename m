From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csharpier: 0.28.2 -> 0.29.1
Date: Wed, 28 Aug 2024 20:36:03 +0000
Message-ID: <338016.patch.787e0e1bf69c@nixpkgs.nixlore.dev>
In-Reply-To: <338016@nixpkgs.nixlore.dev>
References: <338016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338016/commits/787e0e1bf69c37d37f11ade5f1f1b640db958ef2
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csharpier/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cs/csharpier/package.nix b/pkgs/by-name/cs/csharpier/package.nix
index 69ac2ade35b1..ab9c003e2765 100644
--- a/pkgs/by-name/cs/csharpier/package.nix
+++ b/pkgs/by-name/cs/csharpier/package.nix
@@ -2,10 +2,10 @@
 
 buildDotnetGlobalTool {
   pname = "csharpier";
-  version = "0.28.2";
+  version = "0.29.1";
   executables = "dotnet-csharpier";
 
-  nugetHash = "sha256-fXyE25niM80pPXCLC80Hm9XEHGUMx0XZOMxdVoA0h18=";
+  nugetHash = "sha256-VW9QzbQfbY3Tz+Gz3hQ7VC4wOtwfIYV1Yq2WJz6bL04=";
 
   meta = with lib; {
     description = "Opinionated code formatter for C#";
