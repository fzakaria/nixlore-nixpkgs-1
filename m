From: "Robin" <github@spampert.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet-repl: 0.3.230 -> 0.3.239
Date: Thu, 20 Mar 2025 07:45:35 +0000
Message-ID: <391498.patch.22f70327aee7@nixpkgs.nixlore.dev>
In-Reply-To: <391498@nixpkgs.nixlore.dev>
References: <391498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391498/commits/22f70327aee70f9182c5eae6e7561db6b889d79a
X-GitHub-Login: SemtexError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotnet-repl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dotnet-repl/package.nix b/pkgs/by-name/do/dotnet-repl/package.nix
index 746819980117..3941b45926fa 100644
--- a/pkgs/by-name/do/dotnet-repl/package.nix
+++ b/pkgs/by-name/do/dotnet-repl/package.nix
@@ -6,12 +6,12 @@
 
 buildDotnetGlobalTool {
   pname = "dotnet-repl";
-  version = "0.3.230";
+  version = "0.3.239";
 
   dotnet-sdk = dotnetCorePackages.sdk_9_0;
   dotnet-runtime = dotnetCorePackages.runtime_9_0;
 
-  nugetHash = "sha256-FtITkDZ0Qbjo0XvQ8psRlIsbEZhMjIhk8mVrHmUxlIg=";
+  nugetHash = "sha256-wn4i0zC56gxnjsgjdiMxLinmUsSROhmimu0lmBZo1hA=";
 
   meta = {
     description = "A polyglot REPL built on .NET Interactive";
