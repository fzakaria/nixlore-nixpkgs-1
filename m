From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: localsend-rs
Date: Wed, 03 Apr 2024 21:59:41 +0000
Message-ID: <300784.c2035675560@nixpkgs.nixlore.dev>
In-Reply-To: <300784@nixpkgs.nixlore.dev>
References: <300784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300784#issuecomment-2035675560
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as far as i can tell the localsend gui app doesnt use localsend as a command but only works when executing a binary in the package unless im missing something.

the binary in the package is named localsend.  anyone who uses the terminal to start apps, or a dmenu_run based wm (dwm, i3, sway) will be unable to launch the gui if they have both packages installed to their profile.  the desktop entry does hardcode the store path, so users of DEs will be mostly unaffected.
