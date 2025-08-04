From: "Petrusion" <Petrusion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.05] Alt+Arrow suddenly changes TTY
Date: Mon, 04 Aug 2025 18:32:27 +0000
Message-ID: <422331.c3151921501@nixpkgs.nixlore.dev>
In-Reply-To: <422331@nixpkgs.nixlore.dev>
References: <422331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422331#issuecomment-3151921501
X-GitHub-Login: Petrusion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I can reproduce it while in console but with a sway session open that doesn't happen.
> 
> Same here: works between virtual terminals, but stops as soon as I'm in the one running the X server. It looks almost like your **keyboard is not in raw mode**.

It (seemingly?) isn't in raw mode for me, `kbd_mode` says `The keyboard is in some unknown mode`

EDIT: and if I do `kbd_mode -s` then next time I press enter it will, again, kick me back into GDM
