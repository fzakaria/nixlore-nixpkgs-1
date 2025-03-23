From: "no-mood" <no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/factorio: disable builting mods introduced with Factorio Space Age
Date: Sun, 23 Mar 2025 21:21:01 +0000
Message-ID: <392183.c2746472975@nixpkgs.nixlore.dev>
In-Reply-To: <392183@nixpkgs.nixlore.dev>
References: <392183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392183#issuecomment-2746472975
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This might just be a config issue. 
> 
> Try adding this to factorio.json:
> ```
>     "mods": 
>     [
>       
>       {
>         "name": "base",
>         "enabled": true
>       },
>       
>       {
>         "name": "elevated-rails",
>         "enabled": false
>       },
>       
>       {
>         "name": "quality",
>         "enabled": false
>       },
>       
>       {
>         "name": "space-age",
>         "enabled": false
>       }
>     ]
> ```

You mean mod-list.json? Or this in the nix config?
