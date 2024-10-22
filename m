From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cisco Packet Tracer 8 install broken
Date: Tue, 22 Oct 2024 12:19:11 +0000
Message-ID: <291445.c2429128882@nixpkgs.nixlore.dev>
In-Reply-To: <291445@nixpkgs.nixlore.dev>
References: <291445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291445#issuecomment-2429128882
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Trying to open PC crashes (Segfault)
> 
> @griffi-gh Opening a PC in packet tracer works for me, can you share more details?
> 
> However IoT devices make PT crash

i have the two required plugins installed using signature removal trick
clicking on the PC makes the window appear, then the whole pt freezes and segfaults.

i also have XDG_CURRENT_DESKTOP set to GNOME to get the gtk ui (qt one looks broken) and forced X11 via GDK_BACKEND=x11

same crash happens with laptop and other pc-like devices (i have resorted to using pt in a windows wm for nyow)


EDIT: nvm plugins are broken, removing PTINTERNAL makes pcs work again
