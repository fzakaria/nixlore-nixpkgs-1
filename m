From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] buildDotnetModule: remove duplicate attribute key
Date: Mon, 23 Sep 2024 00:41:46 +0000
Message-ID: <343837.patch.00fe5f61bafc@nixpkgs.nixlore.dev>
In-Reply-To: <343837@nixpkgs.nixlore.dev>
References: <343837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343837/commits/00fe5f61bafc8ef87f495747ea9da3ba2f2f17ee
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dotnet/build-dotnet-module/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index bffdcd6e1315..950a17b8b256 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -216,7 +216,6 @@ stdenvNoCC.mkDerivation (
       "projectFile"
       "projectReferences"
       "runtimeDeps"
-      "runtimeId"
       "disabledTests"
       "testProjectFile"
       "buildType"
