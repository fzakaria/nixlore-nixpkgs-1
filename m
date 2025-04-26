From: "thevar1able" <thevar1able@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickhouse: 24.3.7.30 -> 25.3.3.42
Date: Sat, 26 Apr 2025 23:37:17 +0000
Message-ID: <401723.rc2061838754@nixpkgs.nixlore.dev>
In-Reply-To: <401723.rc2061589174@nixpkgs.nixlore.dev>
References: <401723@nixpkgs.nixlore.dev> <401723.rc2061589174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401723#discussion_r2061838754
X-GitHub-Login: thevar1able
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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 401723`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clickhouse
