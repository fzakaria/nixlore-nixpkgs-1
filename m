From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bonsaid: init
Date: Thu, 19 Dec 2024 14:26:32 +0000
Message-ID: <347818.rc1892292443@nixpkgs.nixlore.dev>
In-Reply-To: <347818.patch.26553428ce61@nixpkgs.nixlore.dev>
References: <347818@nixpkgs.nixlore.dev> <347818.patch.26553428ce61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347818#discussion_r1892292443
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/bonsaid.nix b/nixos/modules/services/desktops/bonsaid.nix
> @@ -0,0 +1,163 @@
> [...]
> +      description = ''
> +        Extra flags to pass to `bonsaid`, such as `[ "-v" ]` to enable verbose logging.
> +      '';
> +    };
> +    settings = lib.mkOption {
> +      type = lib.types.listOf transitionType;
> +      description = ''
> +        State transition definitions. See the upstream [[README]](https://git.sr.ht/~stacyharper/bonsai)

Probably a typo...
```suggestion
        State transition definitions. See the upstream [README](https://git.sr.ht/~stacyharper/bonsai)
```
