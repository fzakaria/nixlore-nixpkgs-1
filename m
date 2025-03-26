From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] SDL2: point alias to sdl2-compat
Date: Wed, 26 Mar 2025 16:21:12 +0000
Message-ID: <393386.r2717854501@nixpkgs.nixlore.dev>
In-Reply-To: <393386@nixpkgs.nixlore.dev>
References: <393386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393386#pullrequestreview-2717854501
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run into some issues when moving some packages manually from SDL2 to sdl2-compat, mostly minor things, like fullscreen not being on by default on wayland, but also `hedgewars`  crashing on `aarch64-linux`: https://github.com/libsdl-org/SDL/issues/12560. Some other apps may also be affected.
