From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamVR 2.0.x not working
Date: Wed, 01 Nov 2023 22:31:26 +0000
Message-ID: <264896.c1789780296@nixpkgs.nixlore.dev>
In-Reply-To: <264896@nixpkgs.nixlore.dev>
References: <264896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264896#issuecomment-1789780296
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How are you installing steam? `programs.steam.enable`?

Yup

> 
> Which graphics driver, desktop environment and display server protocol is this? It worked on AMDGPU, i3 and X11 for me.

AMDGPU on Sway. This might be an issue with Wayland specifically here but I am not sure how exactly. As it works without the pressure-vessel based runtime, it could very well be some library that's missing during runtime.

I could try X11, too but I assume it is going to work fine there.
