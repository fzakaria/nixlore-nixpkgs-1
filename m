From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Mon, 28 Apr 2025 14:23:34 +0000
Message-ID: <356477.rc2063776235@nixpkgs.nixlore.dev>
In-Reply-To: <356477.patch.07dde5f4c468@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev> <356477.patch.07dde5f4c468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#discussion_r2063776235
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
> @@ -118,6 +118,29 @@
> [...]
> +        ''
> +          `i18n.supportedLocales` is deprecated in favor of `i18n.extraLocales`,
> +          and it seems you are using `i18n.supportedLocales` and forgot to
> +          include some locales specified in `i18n.defaultLocale`,
> +          `i18n.extraLocales` or `i18n.extraLocaleSettings`.
> +
> +          If you're trying to install additional locales not specified in
> +          ``i18n.defaultLocale` or `i18n.extraLocaleSettings`, consider adding

Sorry to be so perfectionist, but:

```suggestion
          `i18n.defaultLocale` or `i18n.extraLocaleSettings`, consider adding
```
