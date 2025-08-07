From: "gilest" <gilest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plexamp: fails to launch (wayland, nvidia)
Date: Thu, 07 Aug 2025 02:51:59 +0000
Message-ID: <400425.c3162237376@nixpkgs.nixlore.dev>
In-Reply-To: <400425@nixpkgs.nixlore.dev>
References: <400425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400425#issuecomment-3162237376
X-GitHub-Login: gilest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not an expert but I think there might be a matrix of factors, for example the `NIXOS_OZONE_WL` setting and the packaged version of plexamp.

I'm pretty certain `--disable-gpu` was having an effect previously.

Here's [a ref](https://github.com/flathub/com.plexamp.Plexamp/issues/117) and [another ref](https://www.reddit.com/r/plexamp/comments/136fj89/470_release_notes/jivy7t0/) to that flag

Can't find any actual docs though 🤔 

Oh I think it might be an Electron/Chromium flag - [ref here](https://www.electronjs.org/docs/latest/api/command-line#class-commandline)
