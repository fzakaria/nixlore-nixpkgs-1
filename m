From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Kitty
Date: Wed, 28 Aug 2024 19:13:51 +0000
Message-ID: <337987.c2316076716@nixpkgs.nixlore.dev>
In-Reply-To: <337987@nixpkgs.nixlore.dev>
References: <337987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337987#issuecomment-2316076716
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, while that issue is in the logs, the issue here is about the line
> 
> ```
> > The font 'Symbols NERD Font Mono' was not found on your system, please install it
>         For full logs, run 'nix log /nix/store/awnxsi0x2wap2wb0pqlgbrjsxdsilm4g-kitty-0.36.1.drv'.
> ```

hm, can you `(nerd fonts.override {fonts = ["Symbols"];})` or smth like it? ik how much NERD Fonts can weight, so i'm currently using `(nerd fonts.override {fonts = ["Iosevka"];})` :D
