From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] dotnet: disable prerelease updates for dotnet 9
Date: Thu, 20 Mar 2025 12:42:27 +0000
Message-ID: <391557.patch.617376fbb167@nixpkgs.nixlore.dev>
In-Reply-To: <391557@nixpkgs.nixlore.dev>
References: <391557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391557/commits/617376fbb167e5a99a05a145dc3ede0b6b950fb0
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/9/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/9/default.nix b/pkgs/development/compilers/dotnet/9/default.nix
index c9ec2ae9a930..1dbae65eb168 100644
--- a/pkgs/development/compilers/dotnet/9/default.nix
+++ b/pkgs/development/compilers/dotnet/9/default.nix
@@ -4,7 +4,6 @@
   releaseManifestFile = ./release.json;
   releaseInfoFile = ./release-info.json;
   bootstrapSdkFile = ./bootstrap-sdk.nix;
-  allowPrerelease = true;
   depsFile = ./deps.json;
   fallbackTargetPackages = dotnetCorePackages.sdk_9_0-bin.targetPackages;
 }
