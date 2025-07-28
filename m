From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sauerbraten: fix build
Date: Mon, 28 Jul 2025 11:34:27 +0000
Message-ID: <413010.c3126811021@nixpkgs.nixlore.dev>
In-Reply-To: <413010@nixpkgs.nixlore.dev>
References: <413010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413010#issuecomment-3126811021
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey guys extremely new to NixOS, loving it so far, though I haven't utilised all its "gloriousness" yet. Issue is I can get sauerbraten to install same errors as mention way up top.
>
> `/nix/store/6vl9b59i822mh3zmri5g4kywahzhp5zw-sdl2-compat-2.32.56-dev/include/SDL2/SDL_syswm.h:68:10: fatal error: X11/Xlib.h: No such file or directory 68 | #include <X11/Xlib.h> | ^~~~~~~~~~~~ compilation terminated.`
>
> Got no idea what to do here, you assistance is greatly appreciated. Thanks in advance.

I assume you're on 25.05? This fix has not been backported. Try using unstable.
