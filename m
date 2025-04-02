From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] SDL2: point alias to sdl2-compat
Date: Wed, 02 Apr 2025 06:42:11 +0000
Message-ID: <393386.c2771483911@nixpkgs.nixlore.dev>
In-Reply-To: <393386@nixpkgs.nixlore.dev>
References: <393386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393386#issuecomment-2771483911
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So how should `love` import it?

`SDL2` in `nixpkgs` happens to be built against `libX11`, that causes `SDL2`'s `<SDL_syswm.h>` to use `libX11`. It's not like users of `SDL2` can pick another backend.
