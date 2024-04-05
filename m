From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dockerRegistry: add `configFile` option
Date: Fri, 05 Apr 2024 14:32:06 +0000
Message-ID: <301815.rc1553762142@nixpkgs.nixlore.dev>
In-Reply-To: <301815.rc1553466326@nixpkgs.nixlore.dev>
References: <301815@nixpkgs.nixlore.dev> <301815.rc1553466326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301815#discussion_r1553762142
X-GitHub-Login: cafkafk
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

I force pushed over it but it was https://github.com/NixOS/nixpkgs/compare/c0219cf0a9edd766933c0de30d8aa44a52c1ce12..3742ff98b45fe38f7164358a0a5cdddf18954fc9
