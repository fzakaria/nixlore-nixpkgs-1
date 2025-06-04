From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Wed, 04 Jun 2025 13:11:19 +0000
Message-ID: <413892.rc2126565360@nixpkgs.nixlore.dev>
In-Reply-To: <413892.patch.2071cbbe8135@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev> <413892.patch.2071cbbe8135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#discussion_r2126565360
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/nixos-tests-for-files.nix b/maintainers/nixos-tests-for-files.nix
> @@ -0,0 +1,25 @@
> +/**
> +  Returns a list of tests for a given list of NixOS module files (and/or other files which will be ignored).
> +
> +  A more detailed structure than a list is available in the `meta.tests` option value.
> +
> +  Example:
> +    nix-build maintainers/nixos-tests-for-files.nix --arg files '[ nixos/modules/services/databases/postgresql.nix ]'

Should this be a list of strings?

```suggestion
    nix-build maintainers/nixos-tests-for-files.nix --arg files '[ "nixos/modules/services/databases/postgresql.nix" ]'
```
