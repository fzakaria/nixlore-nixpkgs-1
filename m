From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add aiosonic and onecache dependency
Date: Sat, 10 Aug 2024 08:15:10 +0000
Message-ID: <332808.rc1712602442@nixpkgs.nixlore.dev>
In-Reply-To: <332808.patch.5f3431731ac8@nixpkgs.nixlore.dev>
References: <332808@nixpkgs.nixlore.dev> <332808.patch.5f3431731ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332808#discussion_r1712602442
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onecache/default.nix b/pkgs/development/python-modules/onecache/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sonic182";
> +    repo = "onecache";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-go/3HntSLzzTmHS9CxGPHT6mwXl+6LuWFmkGygGIjqU=";
> +  };
> +
> +  nativeBuildInputs = [ poetry-core ];

```suggestion
  build-system = [ poetry-core ];
```
