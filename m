From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcomix: 2.2.1 -> 3.0.0
Date: Mon, 08 Jan 2024 17:59:06 +0000
Message-ID: <279598.rc1445084816@nixpkgs.nixlore.dev>
In-Reply-To: <279598.rc1445070629@nixpkgs.nixlore.dev>
References: <279598@nixpkgs.nixlore.dev> <279598.rc1445070629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279598#discussion_r1445084816
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcomix/package.nix b/pkgs/by-name/mc/mcomix/package.nix
> @@ -8,37 +8,53 @@
> [...]
> -  version = "2.2.1";
> +  version = "3.0.0";
> +  pyproject = true;
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/mcomix/${pname}-${version}.tar.gz";
> -    hash = "sha256-fmnlPhNCN6YR3lW2YCMEAbEiWVigcfFDq1tDQ1eTNkA=";
> +    url = "mirror://sourceforge/mcomix/mcomix-${version}.tar.gz";

https://github.com/NixOS/nixpkgs/pull/279598#discussion_r1444620777

This is really something that depends on the person, but in general it is arguably easier to read an URL that does not parametrize unnecessary things like `pname`.
