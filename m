From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnetCorePackages.dotnet_8.sdk: remove `updateScript` to fix eval
Date: Wed, 06 Mar 2024 03:29:11 +0000
Message-ID: <293646.patch.7ec8dcecec48@nixpkgs.nixlore.dev>
In-Reply-To: <293646@nixpkgs.nixlore.dev>
References: <293646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293646/commits/7ec8dcecec48d78b5715eeb669cb7dc9feeb1849
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/packages.nix b/pkgs/development/compilers/dotnet/packages.nix
index 3eef77ff7144..c7a8e048121e 100644
--- a/pkgs/development/compilers/dotnet/packages.nix
+++ b/pkgs/development/compilers/dotnet/packages.nix
@@ -36,7 +36,7 @@ in {
     '';
 
     passthru = {
-      inherit (vmr) icu targetRid updateScript;
+      inherit (vmr) icu targetRid;
     };
 
     meta = vmr.meta // {
