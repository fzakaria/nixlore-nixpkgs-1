From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nginx: add strictTransportSecurity options
Date: Tue, 22 Oct 2024 13:32:39 +0000
Message-ID: <350302.rc1810738961@nixpkgs.nixlore.dev>
In-Reply-To: <350302.patch.843aa8a01ff9@nixpkgs.nixlore.dev>
References: <350302@nixpkgs.nixlore.dev> <350302.patch.843aa8a01ff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350302#discussion_r1810738961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -212,6 +212,86 @@ with lib;
> [...]
> +        type = types.int;
> +        default = 63072000;
> +        description = ''
> +          If HTTP Strict Transport Security (HSTS) is enabled by
> +          `strictTransportSecurity.enable`, this is how long the browser is
> +          instructed to retain the setting, in seconds. 2 years (63072000 seconds)
> +          is recommended, but if you're introducing HSTS for the first time on an
> +          existing site you may want to ramp up the value gradually, or set it to

```suggestion
          This is how long the browser is instructed to retain the HSTS setting in seconds.
          2 years (63072000 seconds) is recommended, but if you're introducing HSTS for the first time on an
          existing site you may want to ramp up the value gradually, or set it to
```
