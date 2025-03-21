From: "Robin" <github@spampert.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet-ef: 9.0.2 -> 9.0.3
Date: Fri, 21 Mar 2025 08:01:58 +0000
Message-ID: <391751.patch.5ee71757c77c@nixpkgs.nixlore.dev>
In-Reply-To: <391751@nixpkgs.nixlore.dev>
References: <391751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391751/commits/5ee71757c77c751e5c56072733946adb37702726
X-GitHub-Login: SemtexError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotnet-ef/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dotnet-ef/package.nix b/pkgs/by-name/do/dotnet-ef/package.nix
index 07584ad7db11..aaca7b41c30c 100644
--- a/pkgs/by-name/do/dotnet-ef/package.nix
+++ b/pkgs/by-name/do/dotnet-ef/package.nix
@@ -2,9 +2,9 @@
 
 buildDotnetGlobalTool {
   pname = "dotnet-ef";
-  version = "9.0.2";
+  version = "9.0.3";
 
-  nugetHash = "sha256-aevR1w8IDXrRLnrR5ax2BaAjGpjOWuBKJ9TzI43p7mc=";
+  nugetHash = "sha256-oRBN6Qh5PuVofmboqCpFJR3hUD+MruRYp4whjd9Yu9g=";
 
   meta = {
     description = "The Entity Framework Core tools help with design-time development tasks.";
