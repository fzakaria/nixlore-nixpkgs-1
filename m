From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nginx: add strictTransportSecurity options
Date: Tue, 22 Oct 2024 13:34:30 +0000
Message-ID: <350302.rc1810742118@nixpkgs.nixlore.dev>
In-Reply-To: <350302.patch.843aa8a01ff9@nixpkgs.nixlore.dev>
References: <350302@nixpkgs.nixlore.dev> <350302.patch.843aa8a01ff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350302#discussion_r1810742118
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -212,6 +212,86 @@ with lib;
> [...]
> +        default = false;
> +        description = ''
> +          If HTTP Strict Transport Security (HSTS) is enabled by
> +          `strictTransportSecurity.enable`, also specify the (non-standard, but
> +          widely recognised) `preload` directive. This allows submitting your
> +          site to https://hstspreload.org/ to be added to the HSTS preload list
> +          used by all major browsers, so that it is not necessary to visit your
> +          site even once to enable HSTS.

```suggestion
          Also specify the `preload` directive. This allows submitting your
          site to https://hstspreload.org/ to be added to the HSTS preload list
          used by all major browsers, so that it is not necessary to visit your
          site even once to enable HSTS.
```
