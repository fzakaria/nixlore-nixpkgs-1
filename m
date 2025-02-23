From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowflake-cli: 3.2.2 -> 3.4.1
Date: Sun, 23 Feb 2025 04:45:00 +0000
Message-ID: <375876.rc1966669628@nixpkgs.nixlore.dev>
In-Reply-To: <375876.patch.1e53f7dd9aa3@nixpkgs.nixlore.dev>
References: <375876@nixpkgs.nixlore.dev> <375876.patch.1e53f7dd9aa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375876#discussion_r1966669628
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
> @@ -104,5 +103,9 @@ python3Packages.buildPythonApplication rec {
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [ vtimofeenko ];
>      mainProgram = "snow";
> +    # Broken because of incompatible pydantic in nixpkgs.
> +    # Upstream PR:
> +    # https://github.com/snowflakedb/snowflake-cli/pull/1965
> +    # broken = true;

```suggestion
```
