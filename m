From: "shuniki" <shuniki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: 2ship2harkinian
Date: Sun, 02 Jun 2024 14:06:54 +0000
Message-ID: <316326.c2143868190@nixpkgs.nixlore.dev>
In-Reply-To: <316326@nixpkgs.nixlore.dev>
References: <316326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316326#issuecomment-2143868190
X-GitHub-Login: shuniki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > Weirdly enough, after installing home-manager with it, the appimage-run method sort of breaks it. It asks for the rom to be put in your home directory but then can't find it. Weird.
> > > 
> > > Using sudo on appimage-run gave a horrendous audio "host is down" error. I had to close kitty to stop it.
> > 
> > My bad, ALSA gave that error. It can't launch sdl_openaudio.
> 
> Doing it without sudo simply crashes it with an error message to send it to the discord.

Moved it back to documents. Cd'd into it. No sudo. Works!!! I was probably being stupid or something lmao
