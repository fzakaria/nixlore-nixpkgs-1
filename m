From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1Password segfaults on startup
Date: Sun, 29 Oct 2023 23:11:27 +0000
Message-ID: <263863.c1784261669@nixpkgs.nixlore.dev>
In-Reply-To: <263863@nixpkgs.nixlore.dev>
References: <263863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263863#issuecomment-1784261669
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I tried to repro this issue a couple more times and I found that it is completely inconsistent. I rebooted my machine 5 times and it worked perfectly fine twice.

Sometimes it works. Sometimes it violently crashes. Sometimes running it under native Wayland will work. Sometimes not! Sometimes only XWayland works. Sometimes both of them crash. 

What could be possibly going on?!?!?!
EDIT: Oh and, Wayland just magically worked again after around 10 minutes. At this point I really wonder if this just runs on magic.
