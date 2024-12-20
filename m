From: "Mansindam" <Mansindam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDL2 ttf build environment
Date: Fri, 20 Dec 2024 21:02:14 +0000
Message-ID: <366927.c2557712162@nixpkgs.nixlore.dev>
In-Reply-To: <366927@nixpkgs.nixlore.dev>
References: <366927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366927#issuecomment-2557712162
X-GitHub-Login: Mansindam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a way to force it through using
```
CFLAGS = `pkg-config --cflags sdl2`
LDFLAGS = `pkg-config --libs sdl2` -lSDL2_ttf
```
This seems a little contrived though.
