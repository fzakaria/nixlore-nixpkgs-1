From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Wed, 13 Nov 2024 13:25:59 +0000
Message-ID: <353513.rc1840274909@nixpkgs.nixlore.dev>
In-Reply-To: <353513.patch.4285cd58c8d9@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev> <353513.patch.4285cd58c8d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1840274909
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/OWNERS b/ci/OWNERS
> @@ -105,6 +105,11 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @NixOS/nix-team @raitobeza
>  /nixos/modules/system/activation/bootspec.nix         @grahamc @cole-h @raitobezarius
>  /nixos/modules/system/activation/bootspec.cue         @grahamc @cole-h @raitobezarius
>  
> +# NixOS Render Docs
> +/pkgs/by-name/ni/nixos-render-docs @fricklerhandwerk @GetPsyched
> +/doc/redirects.json                @fricklerhandwerk @GetPsyched
> +/nixos/doc/manual/redirects.json   @fricklerhandwerk @GetPsyched

```suggestion
# NixOS Render Docs
/pkgs/by-name/ni/nixos-render-docs @fricklerhandwerk @GetPsyched @hsjobeki
/doc/redirects.json                @fricklerhandwerk @GetPsyched @hsjobeki
/nixos/doc/manual/redirects.json   @fricklerhandwerk @GetPsyched @hsjobeki
```
