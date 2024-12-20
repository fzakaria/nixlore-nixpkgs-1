From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sieve: init at 0.6.1-unstable-2025-01-06
Date: Fri, 20 Dec 2024 15:08:31 +0000
Message-ID: <331070.rc1894052340@nixpkgs.nixlore.dev>
In-Reply-To: <331070.patch.f809e4cb880c@nixpkgs.nixlore.dev>
References: <331070@nixpkgs.nixlore.dev> <331070.patch.f809e4cb880c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331070#discussion_r1894052340
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sieve/package.nix b/pkgs/by-name/si/sieve/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +        "Network"
> +        "Email"
> +      ];
> +    })
> +  ];
> +
> +  meta = {
> +    description = "A sieve script editor";

According to [the docs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes), `meta.description` should not start with an indefinite article.

```suggestion
    description = "Sieve script editor";
```
