From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cve-bin-tool: 3.3 -> 3.4
Date: Mon, 14 Apr 2025 20:53:25 +0000
Message-ID: <369188.rc2042911580@nixpkgs.nixlore.dev>
In-Reply-To: <369188.patch.96c8bfa278c1@nixpkgs.nixlore.dev>
References: <369188@nixpkgs.nixlore.dev> <369188.patch.96c8bfa278c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369188#discussion_r2042911580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cve-bin-tool/default.nix b/pkgs/tools/security/cve-bin-tool/default.nix
> @@ -70,24 +43,38 @@ buildPythonApplication rec {
>      rpmfile
>      setuptools
>      xmlschema
> +    zipp
>      zstandard
>    ];

```suggestion
  ] ++ aiohttp.optional-dependencies.speedups;
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/aiohttp/default.nix#L91
