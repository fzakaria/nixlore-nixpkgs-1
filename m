From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wikiman: init at 2.13.2
Date: Thu, 05 Dec 2024 13:32:12 +0000
Message-ID: <359410.rc1871391769@nixpkgs.nixlore.dev>
In-Reply-To: <359410.rc1871373499@nixpkgs.nixlore.dev>
References: <359410@nixpkgs.nixlore.dev> <359410.rc1871373499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359410#discussion_r1871391769
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wikiman/package.nix b/pkgs/by-name/wi/wikiman/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    let
> +      runtimeDependencies = [
> +        fzf
> +        ripgrep
> +        gawk
> +        w3m
> +        coreutils
> +        parallel

:v
