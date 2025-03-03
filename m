From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python313Packages.evohome-async: 0.4.21 -> 1.0.2
Date: Mon, 03 Mar 2025 19:44:05 +0000
Message-ID: <380350.rc1978094957@nixpkgs.nixlore.dev>
In-Reply-To: <380350@nixpkgs.nixlore.dev>
References: <380350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380350#discussion_r1978094957
X-GitHub-Login: dotlambda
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

What about debugpy?
https://github.com/zxdavb/evohome-async/blob/1.0.2/requirements_cli.txt#L18
