From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] buildDotnetModule: fix typo
Date: Tue, 16 Jul 2024 13:19:33 +0000
Message-ID: <327651.patch.7402aa90cff5@nixpkgs.nixlore.dev>
In-Reply-To: <327651@nixpkgs.nixlore.dev>
References: <327651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327651/commits/7402aa90cff52a03f14e680346fa4038a1e17e93
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dotnet/build-dotnet-module/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index 39e79e026654..90e92cd4c4e5 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -80,7 +80,7 @@
   # Whether to use an alternative wrapper, that executes the application DLL using the dotnet runtime from the user environment. `dotnet-runtime` is provided as a default in case no .NET is installed
   # This is useful for .NET tools and applications that may need to run under different .NET runtimes
 , useDotnetFromEnv ? false
-  # Whether to explicitly enable UseAppHost when building. This is redundant if useDotnetFromEnv is enabledz
+  # Whether to explicitly enable UseAppHost when building. This is redundant if useDotnetFromEnv is enabled
 , useAppHost ? true
   # The dotnet SDK to use.
 , dotnet-sdk ? dotnetCorePackages.sdk_6_0
