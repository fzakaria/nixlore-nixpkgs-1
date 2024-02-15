From: "ElrohirGT" <ElrohirGT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: where-is-my-sddm theme doesn't display background image
Date: Thu, 15 Feb 2024 15:19:01 +0000
Message-ID: <289060.c1946306871@nixpkgs.nixlore.dev>
In-Reply-To: <289060@nixpkgs.nixlore.dev>
References: <289060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289060#issuecomment-1946306871
X-GitHub-Login: ElrohirGT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, using full paths is not the nix way. It is better to put a background image near to your configuration and specify the path to it relative to the file in which you specify it.
> 
> ```nix
> # /etc/nixos/configuration.nix
> (where-is-my-sddm-theme.override {
>     themeConfig.General = {
>         background = ./login-background.jpg;
>         backgroundMode = "fill";
>     };
> })
> ```
> 
> The background should be located at `/etc/nixos/login-background.jpg`

I didn't know that, gonna try it! Probably would be good to add that to the docs just to help newbies like me hehe
