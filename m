From: "nathan-gs" <nathan-gs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ebusd: clean up module
Date: Fri, 03 May 2024 06:42:53 +0000
Message-ID: <308500.rc1588798648@nixpkgs.nixlore.dev>
In-Reply-To: <308500.patch.aa10bacb813a@nixpkgs.nixlore.dev>
References: <308500@nixpkgs.nixlore.dev> <308500.patch.aa10bacb813a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308500#discussion_r1588798648
X-GitHub-Login: nathan-gs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/ebusd.nix b/nixos/modules/services/home-automation/ebusd.nix
> @@ -81,7 +49,7 @@ in
>        type = types.str;
>        default = "https://cfg.ebusd.eu/";
>        description = ''
> -        Read CSV config files from PATH (local folder or HTTPS URL) [https://cfg.ebusd.eu/]
> +        Directory to read CSV config files from. This can be a local folder or an URL.

a url, not an url
