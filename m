From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: 18.0.2 -> 18.1.0
Date: Tue, 12 Mar 2024 14:56:09 +0000
Message-ID: <295060.rc1521622213@nixpkgs.nixlore.dev>
In-Reply-To: <295060.patch.7dfe004fa4de@nixpkgs.nixlore.dev>
References: <295060@nixpkgs.nixlore.dev> <295060.patch.7dfe004fa4de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295060#discussion_r1521622213
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
> @@ -10,20 +10,20 @@
> [...]
>  
>    # TODO: unify this to one hash because updater do not support this
>    cargoHash =
>      if stdenv.isLinux
> -    then "sha256-1yGv6Tmp7QhxIu3GNyRzK1i9Ghcil30+e8gTvyeKiZs="
> -    else "sha256-+QdtQuXTk7Aw7xwelVDp/0T7FAYOnhDqSjazGemzSLw=";
> +    then "sha256-LKHBXm9ZThX96JjxJb8d7cRdhWL1t/3aG3Qq1TYBC74="
> +    else "sha256-+QdtQuXTk7Aw7xwelVDp/2T7FAYOnhDqSjazGemzSLw=";

```diff
diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index b042f6373360..866b411c46f2 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage rec {
   cargoHash =
     if stdenv.isLinux
     then "sha256-LKHBXm9ZThX96JjxJb8d7cRdhWL1t/3aG3Qq1TYBC74="
-    else "sha256-+QdtQuXTk7Aw7xwelVDp/2T7FAYOnhDqSjazGemzSLw=";
+    else "sha256-RSkC062XB5zy3lmI0OQhJfJ6FqFWXhpMPNIIqbrrlso=";
 
   # atuin's default features include 'check-updates', which do not make sense
   # for distribution builds. List all other default features.
```
