From: "Alessandro Suha" <github@plarp.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update all-packages.nix
Date: Tue, 17 Oct 2023 19:11:47 +0000
Message-ID: <261695.patch.426d611a356c@nixpkgs.nixlore.dev>
In-Reply-To: <261695@nixpkgs.nixlore.dev>
References: <261695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261695/commits/426d611a356c393390ab2799b2cbdd3bd9223829
X-GitHub-Login: plarpoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add sts and lts
---
 pkgs/top-level/all-packages.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 33244626ea97..a8d5f9792c86 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -913,9 +913,13 @@ with pkgs;
   dotnet-aspnetcore_7 = dotnetCorePackages.aspnetcore_7_0;
   dotnet-aspnetcore_8 = dotnetCorePackages.aspnetcore_8_0;
 
-  dotnet-sdk = dotnetCorePackages.sdk_6_0;
-  dotnet-runtime = dotnetCorePackages.runtime_6_0;
-  dotnet-aspnetcore = dotnetCorePackages.aspnetcore_6_0;
+  dotnet-sdk-sts = dotnetCorePackages.sdk_7_0;
+  dotnet-runtime-sts = dotnetCorePackages.runtime_7_0;
+  dotnet-aspnetcore-sts = dotnetCorePackages.aspnetcore_7_0;
+
+  dotnet-sdk-lts = dotnetCorePackages.sdk_6_0;
+  dotnet-runtime-lts = dotnetCorePackages.runtime_6_0;
+  dotnet-aspnetcore-lts = dotnetCorePackages.aspnetcore_6_0;
 
   buildDotnetModule = callPackage ../build-support/dotnet/build-dotnet-module { };
   nuget-to-nix = callPackage ../build-support/dotnet/nuget-to-nix { };
