From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: Explain how to add to the default list
Date: Sat, 08 Mar 2025 18:18:42 +0000
Message-ID: <375079.rc1986128682@nixpkgs.nixlore.dev>
In-Reply-To: <375079.patch.5d5a37bc5762@nixpkgs.nixlore.dev>
References: <375079@nixpkgs.nixlore.dev> <375079.patch.5d5a37bc5762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375079#discussion_r1986128682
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

IMO we should rather move this from default to config. Then we would append by default and avoid this all together.
