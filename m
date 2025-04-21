From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 4.0.1 -> 4.0.2
Date: Mon, 21 Apr 2025 02:18:57 +0000
Message-ID: <400349.rc2051880475@nixpkgs.nixlore.dev>
In-Reply-To: <400349.patch.6baea2949423@nixpkgs.nixlore.dev>
References: <400349@nixpkgs.nixlore.dev> <400349.patch.6baea2949423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400349#discussion_r2051880475
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
> @@ -188,10 +188,6 @@ stdenv.mkDerivation (finalAttrs: {
>      # * <https://github.com/LnL7/nix-darwin/issues/122>
>      # * <https://github.com/fish-shell/fish-shell/issues/7142>
>      ./nix-darwin-path.patch
> -
> -    # remove 4.0.2
> -    # https://github.com/fish-shell/fish-shell/issues/11254
> -    ./1d78c8bd4295262a3118f478e6b3a7c7536fa282.patch

You should delete this file too :)
