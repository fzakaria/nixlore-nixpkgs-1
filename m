From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glances: 3.4.0.5 -> 4.0.3
Date: Wed, 15 May 2024 23:51:27 +0000
Message-ID: <311797.rc1602379421@nixpkgs.nixlore.dev>
In-Reply-To: <311797.patch.c8e43c4359ea@nixpkgs.nixlore.dev>
References: <311797@nixpkgs.nixlore.dev> <311797.patch.c8e43c4359ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311797#discussion_r1602379421
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/glances/default.nix b/pkgs/applications/system/glances/default.nix
> @@ -43,14 +61,25 @@ buildPythonApplication rec {
> [...]
>      py-cpuinfo
> +    pydantic
> +    fastapi
> +    uvicorn
> +    requests
> +    jinja2
> +    orjson
> +    prometheus_client

```suggestion
    prometheus-client
```
