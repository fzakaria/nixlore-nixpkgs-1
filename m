From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet-repl: 0.3.239 -> 0.3.247
Date: Wed, 28 May 2025 05:19:30 +0000
Message-ID: <411639.patch.07a2ef8a4aed@nixpkgs.nixlore.dev>
In-Reply-To: <411639@nixpkgs.nixlore.dev>
References: <411639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411639/commits/07a2ef8a4aedf3cb67b444455a5e7815fcce7946
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotnet-repl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/dotnet-repl/package.nix b/pkgs/by-name/do/dotnet-repl/package.nix
index 3941b45926fa..eb9cda528b7d 100644
--- a/pkgs/by-name/do/dotnet-repl/package.nix
+++ b/pkgs/by-name/do/dotnet-repl/package.nix
@@ -6,15 +6,15 @@
 
 buildDotnetGlobalTool {
   pname = "dotnet-repl";
-  version = "0.3.239";
+  version = "0.3.247";
 
   dotnet-sdk = dotnetCorePackages.sdk_9_0;
   dotnet-runtime = dotnetCorePackages.runtime_9_0;
 
-  nugetHash = "sha256-wn4i0zC56gxnjsgjdiMxLinmUsSROhmimu0lmBZo1hA=";
+  nugetHash = "sha256-nD5GqLG+3VAWMy/8E9XviwJq2wKBg+BISlcB4xWtrx4=";
 
   meta = {
-    description = "A polyglot REPL built on .NET Interactive";
+    description = "Polyglot REPL built on .NET Interactive";
     homepage = "https://github.com/jonsequitur/dotnet-repl";
     license = lib.licenses.mit;
     mainProgram = "dotnet-repl";
