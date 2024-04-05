From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dockerRegistry: add `configFile` option
Date: Fri, 05 Apr 2024 13:27:33 +0000
Message-ID: <301815.rc1553638427@nixpkgs.nixlore.dev>
In-Reply-To: <301815.rc1553466326@nixpkgs.nixlore.dev>
References: <301815@nixpkgs.nixlore.dev> <301815.rc1553466326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301815#discussion_r1553638427
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/docker-registry.nix b/nixos/modules/services/misc/docker-registry.nix
> @@ -106,6 +108,16 @@ in {
>        type = types.attrs;
>      };
>  
> +    configFile = lib.mkOption {
> +      default = null;

Which commit was that? I can't grok that error message being related -- looks more like it needs a `literalExpression`, `defaultText`, or something like that, in order to render the manual
