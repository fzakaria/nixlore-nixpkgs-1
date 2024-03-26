From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Switch the `pkgs/by-name` check to a separate repository
Date: Tue, 26 Mar 2024 20:27:06 +0000
Message-ID: <297901.rc1540055651@nixpkgs.nixlore.dev>
In-Reply-To: <297901.rc1540031923@nixpkgs.nixlore.dev>
References: <297901@nixpkgs.nixlore.dev> <297901.rc1540031923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297901#discussion_r1540055651
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
> @@ -108,13 +108,13 @@ There's some limitations as to which packages can be defined using this structur
>  
>  ## Validation
>  
> -CI performs [certain checks](../test/nixpkgs-check-by-name/README.md#validity-checks) on the `pkgs/by-name` structure.
> -This is done using the [`nixpkgs-check-by-name` tool](../test/nixpkgs-check-by-name).
> +CI performs [certain checks](https://github.com/NixOS/nixpkgs-check-by-name?tab=readme-ov-file#validity-checks) on the `pkgs/by-name` structure.

Doesn't seem necessary, but yeah that's an option :)
