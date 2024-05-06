From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TETR.IO (PLUS) - "WebGL crashes" when showing tooltips
Date: Mon, 06 May 2024 01:17:53 +0000
Message-ID: <309293.c2095045381@nixpkgs.nixlore.dev>
In-Reply-To: <309293@nixpkgs.nixlore.dev>
References: <309293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309293#issuecomment-2095045381
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Done, `$HOME/.config/tetrio-desktop` got regenerated, I logged in again, no settings changed. The bug is still happening, but by running `tetrio` with `NIXOS_OZONE_WL=true`, it's SO laggy but no bug...
> 
> 
> 
> Will see if I can get Wayland in my Ubuntu VM and try there, and also try in Plasma X11 (I think I have it) later

Also interesting, I'm personally running intel igpu, Wayland KDE, Tetrio with Wayland electron, not having this issue or unbearable performance... in fact performance is better than v8. 

Is there also anything relevant in terminal output?
