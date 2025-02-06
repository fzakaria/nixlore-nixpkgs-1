From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos-generate-config: add --flake option
Date: Thu, 06 Feb 2025 12:18:58 +0000
Message-ID: <379750.rc1944626367@nixpkgs.nixlore.dev>
In-Reply-To: <379750.r2598510181@nixpkgs.nixlore.dev>
References: <379750@nixpkgs.nixlore.dev> <379750.r2598510181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379750#discussion_r1944626367
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -55,6 +55,25 @@ let
>      withReexec = true;
>    };
>  
> +  defaultFlakeTemplate = ''
> +    {
> +      inputs = {
> +
> +        # NOTE: Replace "nixos-${config.system.nixos.release}" on new releases

```suggestion
        # NOTE: Replace "nixos-${config.system.nixos.release}" (after reading the release notes) on new releases
```
