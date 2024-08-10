From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add aiosonic and onecache dependency
Date: Sat, 10 Aug 2024 08:10:11 +0000
Message-ID: <332808.rc1712600522@nixpkgs.nixlore.dev>
In-Reply-To: <332808.patch.e7c47c701bdd@nixpkgs.nixlore.dev>
References: <332808@nixpkgs.nixlore.dev> <332808.patch.e7c47c701bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332808#discussion_r1712600522
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosonic/default.nix b/pkgs/development/python-modules/aiosonic/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  pythonOlder,
> +  fetchFromGitHub,
> +  poetry-core,
> +  # install_requires
> +  charset-normalizer,
> +  h2,
> +  onecache,
> +  pytest,

```suggestion
  # test dependencies
  asgiref,
  black,
  django,
  click,
  httpx,
  proxy-py,
  pytest-aiohttp,
  pytest-asyncio,
  pytest-django,
  pytest-mock,
  pytest-sugar,
  pytest-timeout,
  uvicorn,
  httptools,
  typed-ast,
  uvloop,
  requests,
  aiohttp,
  aiodns,
  pytestCheckHook,
  nodejs,
```
