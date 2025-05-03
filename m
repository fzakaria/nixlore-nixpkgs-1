From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-mit: unbreak after github pr moved
Date: Sat, 03 May 2025 10:45:25 +0000
Message-ID: <403858.rc2072370338@nixpkgs.nixlore.dev>
In-Reply-To: <403858.patch.d6f75ac41e3d@nixpkgs.nixlore.dev>
References: <403858@nixpkgs.nixlore.dev> <403858.patch.d6f75ac41e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403858#discussion_r2072370338
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-mit/package.nix b/pkgs/by-name/gi/git-mit/package.nix
> @@ -29,8 +29,9 @@ rustPlatform.buildRustPackage {
>  
>    cargoPatches = [
>      (fetchpatch {
> +      # https://github.com/PurpleBooth/git-mit/pull/1543
>        name = "libgit2-update.patch";
> -      url = "https://github.com/PurpleBooth/git-mit/pull/1543/commits/3e82a4f5017972c7d28151a468bb71fe7d2279e0.patch";
> +      url = "https://github.com/PurpleBooth/git-mit/commit/3e82a4f5017972c7d28151a468bb71fe7d2279e0.patch";

Please include the patch as file. https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#patches
