From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csmash: init at 0.6.6
Date: Mon, 20 Nov 2023 20:07:13 +0000
Message-ID: <268627.c1819725216@nixpkgs.nixlore.dev>
In-Reply-To: <268627@nixpkgs.nixlore.dev>
References: <268627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268627#issuecomment-1819725216
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> on sway + nvidia
> 
> ```
> ➜ csmash 
> datadir = /nix/store/0c43ps502z8j7g8bcn951120j1xmvplk-csmash-0.6.6/share/games/csmash
> SDL initialize failed
> : Resource temporarily unavailable
>  echo $SDL_VIDEODRIVER 
> wayland
> ```

@teto, I don't know how to make the game work on Wayland. It was designed in the early 2000s. It works with X11, I tested.
I can add X11 requirement in the package description if it's a good practice.
