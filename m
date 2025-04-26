From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickhouse: 24.3.7.30 -> 25.3.3.42
Date: Sat, 26 Apr 2025 20:10:03 +0000
Message-ID: <401723.rc2061589174@nixpkgs.nixlore.dev>
In-Reply-To: <401723.patch.6dbec0e85435@nixpkgs.nixlore.dev>
References: <401723@nixpkgs.nixlore.dev> <401723.patch.6dbec0e85435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401723#discussion_r2061589174
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
> @@ -13,36 +13,23 @@
> [...]
>    src = fetchFromGitHub rec {
>      owner = "ClickHouse";
>      repo = "ClickHouse";
>      rev = "v${version}-lts";
>      fetchSubmodules = true;
>      name = "clickhouse-${rev}.tar.gz";
> -    hash = "sha256-xIqn1cRbuD3NpUC2c7ZzvC8EAmg+XOXCkp+g/HTdIc0=";
> +    hash = "sha256-WajMKXrWv5oqhTuQLbY1tBDTtII5oeErNyB5fwkWKfs=";

```suggestion
    hash = "sha256-VYT6Rnq7LaV9fZc4LJ9YtbWQDgEARYok8MjVfg8itIg=";
```
