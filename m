From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stalwart-mail: add openFirewall option
Date: Mon, 01 Jul 2024 12:09:43 +0000
Message-ID: <314525.rc1660952590@nixpkgs.nixlore.dev>
In-Reply-To: <314525.rc1660945512@nixpkgs.nixlore.dev>
References: <314525@nixpkgs.nixlore.dev> <314525.rc1660945512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314525#discussion_r1660952590
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
> @@ -9,22 +9,31 @@ let
> [...]
> +        Whether to open TCP firewall ports, which are specified in
> +        {option}`services.stalwart-mail.settings.listener` on all interfaces.
>        '';
>      };
> +
> +    settings = mkOption {
> +      inherit (configFormat) type;
> +    };

Thanks fixed :)
