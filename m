From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mobilizon: update nginx config, mobilizon: fix media proxy
Date: Tue, 18 Feb 2025 10:40:41 +0000
Message-ID: <374273.rc1959488090@nixpkgs.nixlore.dev>
In-Reply-To: <374273.patch.92dfde3dd8ab@nixpkgs.nixlore.dev>
References: <374273@nixpkgs.nixlore.dev> <374273.patch.92dfde3dd8ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374273#discussion_r1959488090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
> @@ -424,34 +427,35 @@ in
> [...]
> +              proxy_http_version 1.1;
> +              proxy_request_buffering off;
>                access_log off;
> -              add_header Cache-Control "public, max-age=31536000, immutable";
> +              add_header Cache-Control "public, max-age=31536000, s-maxage=31536000, immutable";
>              '';
>            };
> +

```suggestion
```
