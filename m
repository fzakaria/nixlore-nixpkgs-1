From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.aiohttp-client-cache: Use standard packaging
Date: Sun, 10 Mar 2024 14:24:14 +0000
Message-ID: <294592.rc1518866329@nixpkgs.nixlore.dev>
In-Reply-To: <294592.patch.06354636e795@nixpkgs.nixlore.dev>
References: <294592@nixpkgs.nixlore.dev> <294592.patch.06354636e795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294592#discussion_r1518866329
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp-client-cache/default.nix b/pkgs/development/python-modules/aiohttp-client-cache/default.nix
> @@ -1,17 +1,25 @@
> [...]
> +, fetchPypi
> +, buildPythonPackage
> +, poetry-core
> +, aiohttp
> +, attrs
> +, itsdangerous
> +, url-normalize
> +, ...}:

```suggestion
}:
```
