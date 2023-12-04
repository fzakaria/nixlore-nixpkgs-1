From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: make redirect status code configurable
Date: Mon, 04 Dec 2023 03:14:41 +0000
Message-ID: <271506.rc1413323840@nixpkgs.nixlore.dev>
In-Reply-To: <271506.patch.a3c60d2ddc9f@nixpkgs.nixlore.dev>
References: <271506@nixpkgs.nixlore.dev> <271506.patch.a3c60d2ddc9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271506#discussion_r1413323840
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -221,7 +222,7 @@ with lib;
>          IP address / port.
>          If there is one server block configured to enable http2, then it is
>          enabled for all server blocks on this IP.
> -        See https://stackoverflow.com/a/39466948/263061.
> +        See <https://stackoverflow.com/a/39466948/263061>.

Stackoverflow as documentation resource? I am impressed
