From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chance: init at 4.0.0
Date: Wed, 10 Jul 2024 19:42:34 +0000
Message-ID: <324090.rc1672844603@nixpkgs.nixlore.dev>
In-Reply-To: <324090.patch.699e2e9d1aa0@nixpkgs.nixlore.dev>
References: <324090@nixpkgs.nixlore.dev> <324090.patch.699e2e9d1aa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324090#discussion_r1672844603
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chance/package.nix b/pkgs/by-name/ch/chance/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    repo = "rollit";
> +    rev = finalAttrs.version;
> +    hash = "sha256-2lZ7iMHMFE1wTSlJj0mIUV62jO0NundYiOC8rdUJGkQ=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-wVZ97dRUozyxOO3ey0Ieom6/y+AEYlBkgWccmRHEm7k=";

```suggestion
    hash = "sha256-Q4CfDQxlhspjg7Et+0zHwZ/iSnp0CnwwpW/gT7htlL8=";
```
