From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {wlroots_0_17, tinywl, dwl, waybox, wio}: update
Date: Wed, 06 Dec 2023 10:50:22 +0000
Message-ID: <269359.rc1417093331@nixpkgs.nixlore.dev>
In-Reply-To: <269359.patch.55037435f8ba@nixpkgs.nixlore.dev>
References: <269359@nixpkgs.nixlore.dev> <269359.patch.55037435f8ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269359#discussion_r1417093331
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14971,6 +14971,10 @@ with pkgs;
>  
>    whsniff = callPackage ../applications/networking/sniffers/whsniff { };
>  
> +  wio = callPackage ../by-name/wi/wio/package.nix {
> +    wlroots = wlroots_0_17;
> +  };
> +

Perhaps this package should be moved out of by-name because of this?
