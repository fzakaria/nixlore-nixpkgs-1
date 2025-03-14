From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: <https://search.nixos.org/options> does not show related packages
Date: Fri, 14 Mar 2025 17:43:54 +0000
Message-ID: <388922.c2725367283@nixpkgs.nixlore.dev>
In-Reply-To: <388922@nixpkgs.nixlore.dev>
References: <388922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388922#issuecomment-2725367283
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I suggest that the services.xserver.videoDrivers option’s documentation say from where these driver
>
> Isn't the "related packages" section good enough?
>
> ```
> [...]
>    Related packages:
> 
>      • amdgpu aka ‘pkgs.xorg.xf86videoamdgpu’[1]
>      • apm aka ‘pkgs.xorg.xf86videoapm’[2]
>      • ark aka ‘pkgs.xorg.xf86videoark’[3]
>      • ast aka ‘pkgs.xorg.xf86videoast’[4]
>      • ati aka ‘pkgs.xorg.xf86videoati’[5]
>      • chips aka ‘pkgs.xorg.xf86videochips’[6]
>      • cirrus aka ‘pkgs.xorg.xf86videocirrus’[7]
>      • dummy aka ‘pkgs.xorg.xf86videodummy’[8]
>      ...
> ```
Ah, I didn't see that. I tend to look up NixOS options at <https://search.nixos.org/options> and forget the offline options list exists. I guess then this ticket is about <https://search.nixos.org/options> not showing related packages, and I might file a separate ticket suggesting that <https://search.nixos.org/options> remind users that the offline options list exists.
