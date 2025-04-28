From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Mon, 28 Apr 2025 14:01:36 +0000
Message-ID: <356477.rc2063729982@nixpkgs.nixlore.dev>
In-Reply-To: <356477.patch.07dde5f4c468@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev> <356477.patch.07dde5f4c468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#discussion_r2063729982
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
> @@ -118,6 +118,25 @@
> [...]
> +              )
> +          )) != [ ]
> +        )
> +        ''
> +          It looks like that you've overriden `i18n.supportedLocales`, but
> +          forgot to include some locales specified in `i18n.defaultLocale`,
> +          `i18n.extraLocales` or `i18n.extraLocaleSettings`. If you're trying to
> +          install additional locales, use `i18n.extraLocales` instead.

Please also squash that improve warning commit to this one.
