From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbittorrent: 4.5.5 -> 4.6.0 + other changes
Date: Wed, 25 Oct 2023 09:48:06 +0000
Message-ID: <263111.c1778901936@nixpkgs.nixlore.dev>
In-Reply-To: <263111@nixpkgs.nixlore.dev>
References: <263111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263111#issuecomment-1778901936
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @foolnotion I'm not aware of possible theming issues on Sway. That said, I've added `qtwayland` as a dependency in the latest force push. I would suggest trying again. Make sure you have the Qt theme set, though. Here's what I use on NixOS:
> 
> ```nix
> qt = {
>   enable = true;
>   platformTheme = "gnome";
>   style = "adwaita";
> };
> ```

I have something similar, I'd suggest worry about this after it gets merged. Just be aware a lot of people have issues with theming e.g. https://github.com/NixOS/nixpkgs/issues/260696
