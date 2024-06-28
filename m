From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binlore: migrate override lore to package passthru
Date: Fri, 28 Jun 2024 19:45:58 +0000
Message-ID: <311811.rc1659246846@nixpkgs.nixlore.dev>
In-Reply-To: <311811.rc1632405240@nixpkgs.nixlore.dev>
References: <311811@nixpkgs.nixlore.dev> <311811.rc1632405240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311811#discussion_r1659246846
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/binlore/default.nix b/pkgs/development/tools/analysis/binlore/default.nix
> @@ -56,58 +56,160 @@ let
> [...]
>      done
>    '');
> -  # TODO: echo for debug, can be removed at some point
> +
> +  /*
> +    Output a directory containing lore for a single drv.
> +
> +    This produces lore for the derivation (via lore.callback) and

Tentatively resolving since this rename is pushed now.
