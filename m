From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python313Packages.evohome-async: 0.4.21 -> 1.0.2
Date: Wed, 05 Mar 2025 08:45:33 +0000
Message-ID: <380350.rc1980947062@nixpkgs.nixlore.dev>
In-Reply-To: <380350.rc1978094957@nixpkgs.nixlore.dev>
References: <380350@nixpkgs.nixlore.dev> <380350.rc1978094957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380350#discussion_r1980947062
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/evohome-async/default.nix b/pkgs/development/python-modules/evohome-async/default.nix
> @@ -1,45 +1,62 @@
> [...]
> -  propagatedBuildInputs = [
> +  dependencies = [
> +    aiofiles
>      aiohttp
> -    click
> +    aiozoneinfo
> +    asyncclick
>      voluptuous

Can we make those optional instead? The upstream does not propagate them either.
