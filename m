From: "tmillr" <tmillr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Kitty
Date: Thu, 29 Aug 2024 04:39:25 +0000
Message-ID: <337987.c2316700990@nixpkgs.nixlore.dev>
In-Reply-To: <337987@nixpkgs.nixlore.dev>
References: <337987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337987#issuecomment-2316700990
X-GitHub-Login: tmillr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, while that issue is in the logs, the issue here is about the line
> 
> ```
> > The font 'Symbols NERD Font Mono' was not found on your system, please install it
>         For full logs, run 'nix log /nix/store/awnxsi0x2wap2wb0pqlgbrjsxdsilm4g-kitty-0.36.1.drv'.
> ```

https://github.com/kovidgoyal/kitty/blob/8eb0b556b7651036f804b034c3960cd52a04c5e3/setup.py#L857

It seems that the font file needs to be put in `./fonts`.
