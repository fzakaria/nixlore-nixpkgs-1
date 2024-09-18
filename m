From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/authelia: complete level enum
Date: Wed, 18 Sep 2024 17:41:19 +0000
Message-ID: <342619.rc1765464126@nixpkgs.nixlore.dev>
In-Reply-To: <342619.patch.abc51d1654fc@nixpkgs.nixlore.dev>
References: <342619@nixpkgs.nixlore.dev> <342619.patch.abc51d1654fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342619#discussion_r1765464126
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
> @@ -165,7 +165,7 @@ let
>  
>              log = {
>                level = mkOption {
> -                type = types.enum [ "info" "debug" "trace" ];
> +                type = types.enum [ "trace" "debug" "info" "warn" "error" ];
>                  default = "debug";
>                  example = "info";
>                  description = "Level of verbosity for logs: info, debug, trace.";

Option description is out of sync now and needs updating.

How about:

```suggestion
                description = "Level of verbosity for logs.";
```
