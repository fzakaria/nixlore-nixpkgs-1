From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_19: drop
Date: Mon, 25 Nov 2024 15:43:42 +0000
Message-ID: <354148.rc1856843049@nixpkgs.nixlore.dev>
In-Reply-To: <354148.rc1856831471@nixpkgs.nixlore.dev>
References: <354148@nixpkgs.nixlore.dev> <354148.rc1856831471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354148#discussion_r1856843049
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-inspect/package.nix b/pkgs/by-name/ni/nix-inspect/package.nix
> @@ -42,6 +43,14 @@ in
>  
>      cargoHash = "sha256-/0CrHqOL4B0Rx0ZbUpW54FiisfpW6UU4uk6wctfCX5c=";
>  
> +    # TODO: Remove this patch when this pull request is merged and released: https://github.com/bluskript/nix-inspect/pull/18
> +    patches = [
> +      (fetchpatch {

Probably needs to also be added to the `workerPackage` in the `let` block above?
