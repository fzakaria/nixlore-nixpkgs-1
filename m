From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Tue, 06 Aug 2024 16:37:05 +0000
Message-ID: <332699.rc1705831609@nixpkgs.nixlore.dev>
In-Reply-To: <332699@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1705831609
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taler-wallet-core/package.nix b/pkgs/by-name/ta/taler-wallet-core/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  python3,
> +  zip,
> +  pnpm,
> +  removeReferencesTo,
> +  srcOnly,
> +}:
> +let
> +  nodePackages = nodejs.pkgs;

```suggestion
```
