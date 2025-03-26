From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] dotnet: disable prerelease updates for dotnet 9
Date: Wed, 26 Mar 2025 21:09:09 +0000
Message-ID: <393510.patch.2b678b496ac7@nixpkgs.nixlore.dev>
In-Reply-To: <393510@nixpkgs.nixlore.dev>
References: <393510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393510/commits/2b678b496ac76319af8ab53bad2ede2f64de11b4
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 617376fbb167e5a99a05a145dc3ede0b6b950fb0)
---
 pkgs/development/compilers/dotnet/9/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/9/default.nix b/pkgs/development/compilers/dotnet/9/default.nix
index 21d73761cc58..179ca4c080c8 100644
--- a/pkgs/development/compilers/dotnet/9/default.nix
+++ b/pkgs/development/compilers/dotnet/9/default.nix
@@ -4,7 +4,6 @@
   releaseManifestFile = ./release.json;
   releaseInfoFile = ./release-info.json;
   bootstrapSdkFile = ./bootstrap-sdk.nix;
-  allowPrerelease = true;
   depsFile = ./deps.json;
   fallbackTargetPackages = dotnetCorePackages.sdk_9_0.targetPackages;
 }
