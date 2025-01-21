From: "daniel-naegele" <daniel-naegele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: extras;google;auto not found
Date: Tue, 21 Jan 2025 17:22:40 +0000
Message-ID: <373785.c2605329881@nixpkgs.nixlore.dev>
In-Reply-To: <373785@nixpkgs.nixlore.dev>
References: <373785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373785#issuecomment-2605329881
X-GitHub-Login: daniel-naegele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the SDL2 lib could not find a proper render driver. I tried to manually specify the render driver via the SDL_VIDEODRIVER env variable, as per https://wiki.libsdl.org/SDL2/FAQUsingSDL#how_do_i_choose_a_specific_video_driver. I tried all of them, but the result was always:
`[E]: SDL_Init failed: * not available` with * being the render driver.

I don't know if this is a compilation issue, i.e. Google would have to recompile with the proper render drivers included, or a problem of my systems setup and/or hardware. Currently I am using a Framework Laptop with their 12th gen Intel processors using Wayland and Gnome. Would someone care to test this on their system? Maybe with different hardware, X11, etc.
