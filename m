From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: update settings documentation
Date: Wed, 06 Nov 2024 10:06:31 +0000
Message-ID: <352989.rc1830721396@nixpkgs.nixlore.dev>
In-Reply-To: <352989.rc1830503253@nixpkgs.nixlore.dev>
References: <352989@nixpkgs.nixlore.dev> <352989.rc1830503253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352989#discussion_r1830721396
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
> @@ -36,7 +36,7 @@ in
>  
>        description = ''
>          Options passed to iwd.
> -        See [here](https://iwd.wiki.kernel.org/networkconfigurationsettings) for supported options.
> +        See `man iwd.config` for supported options.

nice, thanks !
