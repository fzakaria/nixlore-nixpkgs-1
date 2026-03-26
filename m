From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: Explain how to add to the default list
Date: Thu, 26 Mar 2026 16:14:56 +0000
Message-ID: <375079.rc2996120467@nixpkgs.nixlore.dev>
In-Reply-To: <375079.rc1986128682@nixpkgs.nixlore.dev>
References: <375079@nixpkgs.nixlore.dev> <375079.rc1986128682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375079#discussion_r2996120467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
> @@ -74,6 +74,18 @@
> [...]
> +
> +          ```nix
> +          i18n.supportedLocales = options.i18n.supportedLocales.default ++ [
> +            "en_US.UTF-8/UTF-8"
> +            "nl_NL.UTF-8/UTF-8"
> +            "nl_NL/ISO-8859-1"
> +          ]
> +          ```

Why do we not set `config.i18n.supportedLocales = options.i18n.supportedLocales.default` in the code itself? If it is not desired people can use mkForce.
