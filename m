From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages: update on 2025-02-28
Date: Sat, 01 Mar 2025 11:37:55 +0000
Message-ID: <385811.c2692161142@nixpkgs.nixlore.dev>
In-Reply-To: <385811@nixpkgs.nixlore.dev>
References: <385811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385811#issuecomment-2692161142
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This fixes it
> 
> ```diff
> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> index 1570aca4962b..3d274be28b21 100644
> --- a/pkgs/development/lua-modules/overrides.nix
> +++ b/pkgs/development/lua-modules/overrides.nix
> @@ -500,6 +500,7 @@ in
>      nativeCheckInputs = [
>        final.nlua
>        final.busted
> +      final.nvim-web-devicons
>        gitMinimal
>        writableTmpDirAsHomeHook
>      ];
> ```

Thanks @PerchunPak!
