From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postfix: modernize, cleanup
Date: Mon, 23 Jun 2025 03:23:20 +0000
Message-ID: <416840.rc2160647672@nixpkgs.nixlore.dev>
In-Reply-To: <416840.rc2160636681@nixpkgs.nixlore.dev>
References: <416840@nixpkgs.nixlore.dev> <416840.rc2160636681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416840#discussion_r2160647672
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -626,6 +715,10 @@ in
>            The main.cf configuration file as key value set.
>  
>            Null values will not be rendered.
> +
> +          ::: {.tip}
> +          Check `postconf -d` for the default values of all settings.

I made the main.cf renderer drop null values in 951a020ed4ab8a684c2a13c8c178ba1cb7785b6d so that there is the option to just use the default.
