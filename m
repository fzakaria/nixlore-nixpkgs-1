From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ludusavi v0.21.0 requires setting ICED_BACKEND variable to tiny-skia in order to function/Vulkan support is broken
Date: Mon, 11 Dec 2023 23:45:20 +0000
Message-ID: <273626.c1851074184@nixpkgs.nixlore.dev>
In-Reply-To: <273626@nixpkgs.nixlore.dev>
References: <273626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273626#issuecomment-1851074184
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't reproduce. Ludusavi launches with no problem on my end.
> 
> Using KDE Plasma, tested both X11 and Wayland.
> 
> Since you mentioned GPUs in the other issue, my GPU is an AMD RX 6700 XT.
> 
> 

I think that has to be the core of the issue, because on my laptop it works fine (it has a Intel iGPU) while the desktop on the other hand, the one that has the issue, has an Nvidia RTX 2600 🤔 Does NixOS have a version of Nvidia drivers that include Vulkan?
