From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plex: Harden plex service
Date: Wed, 01 May 2024 23:40:39 +0000
Message-ID: <293118.rc1586924799@nixpkgs.nixlore.dev>
In-Reply-To: <293118.patch.201a5ff61faa@nixpkgs.nixlore.dev>
References: <293118@nixpkgs.nixlore.dev> <293118.patch.201a5ff61faa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293118#discussion_r1586924799
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/plex.nix b/nixos/modules/services/misc/plex.nix
> @@ -93,6 +93,15 @@ in
>          '';
>        };
>  
> +      accelerationDevices = mkOption {
> +        type = types.listOf types.str;
> +        default = [];

```suggestion
        default = [];
        example = [ "/dev/dri/renderD128" ];
```
