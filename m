From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: add auto prune randomizedDelaySec and persistent options
Date: Fri, 14 Mar 2025 09:27:46 +0000
Message-ID: <301547.rc1995224935@nixpkgs.nixlore.dev>
In-Reply-To: <301547.patch.60c2199e2dd5@nixpkgs.nixlore.dev>
References: <301547@nixpkgs.nixlore.dev> <301547.patch.60c2199e2dd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301547#discussion_r1995224935
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -160,6 +160,34 @@ in
> [...]
> +        '';
> +      };
> +
> +      persistent = mkOption {
> +        default = true;
> +        type = types.bool;
> +        example = false;
> +        description = lib.mdDoc ''

```suggestion
        description = ''
```
These are no longer needed.
