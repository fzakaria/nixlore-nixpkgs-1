From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shopify-cli: v2.34.0 -> v3.63.2
Date: Fri, 05 Jul 2024 15:52:10 +0000
Message-ID: <324811.rc1666954960@nixpkgs.nixlore.dev>
In-Reply-To: <324811@nixpkgs.nixlore.dev>
References: <324811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324811#discussion_r1666954960
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shopify-cli_3/package.nix b/pkgs/by-name/sh/shopify-cli_3/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      ./package-lock.json
> +    ];
> +  };
> +
> +  npmDepsHash = "sha256-6CEDcWXZXYHFrT2xpbj5NwMrbDZXH6HclgTGkfKDlJs=";
> +  dontNpmBuild = true;
> +
> +  buildInputs = [ makeWrapper ];

```suggestion
  nativeBuildInputs = [ makeWrapper ripgrep ];
```
