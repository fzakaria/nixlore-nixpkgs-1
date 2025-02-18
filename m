From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] age-plugin-tpm: 0.2.0 -> 0.3.0
Date: Tue, 18 Feb 2025 18:01:35 +0000
Message-ID: <382630.rc1960253360@nixpkgs.nixlore.dev>
In-Reply-To: <382630.rc1959475429@nixpkgs.nixlore.dev>
References: <382630@nixpkgs.nixlore.dev> <382630.rc1959475429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382630#discussion_r1960253360
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-tpm/package.nix b/pkgs/by-name/ag/age-plugin-tpm/package.nix
> @@ -39,10 +43,15 @@ buildGoModule rec {
> [...]
> +    platforms = platforms.all;
>      maintainers = with maintainers; [
>        kranzes
>        sgo
>      ];
>    };
> +
> +  passthru.tests = {

Done! I was curious if there was a style guide for this kind of stuff? Also wondering about the sort order of callPackage args, if there's a style that's preferred. Thanks!
