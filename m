From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] python311Packages.pydantic: 1.10.12 -> 2.3.0
Date: Fri, 24 Nov 2023 14:23:35 +0000
Message-ID: <269633.rc1404405867@nixpkgs.nixlore.dev>
In-Reply-To: <269633.patch.4d3ce6f0478c@nixpkgs.nixlore.dev>
References: <269633@nixpkgs.nixlore.dev> <269633.patch.4d3ce6f0478c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269633#discussion_r1404405867
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
> @@ -1,124 +1,77 @@
> [...]
>        email-validator
>      ];
>    };
>  
>    nativeCheckInputs = [
> +    dirty-equals
> +    faker
> +    pytest-benchmark

```suggestion
```
we don't need to waste compute for benchmarking
