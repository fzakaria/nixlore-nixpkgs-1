From: "JuxGD" <JuxGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TETR.IO (PLUS) - "WebGL crashes" when showing tooltips
Date: Sun, 05 May 2024 21:10:41 +0000
Message-ID: <309293.c2094951793@nixpkgs.nixlore.dev>
In-Reply-To: <309293@nixpkgs.nixlore.dev>
References: <309293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309293#issuecomment-2094951793
X-GitHub-Login: JuxGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also happening on X11. https://files.catbox.moe/0z09ix.mp4
###### i also tried with `NIXOS_OZONE_WL=true` for some reason, don't really know why lmao

As it turns out, I was already using Wayland in my Ubuntu VM. Forgot that was the default now. Just to make sure I wasn't missing anything I wanted to try with the "Ubuntu on Xorg" option as well, but it wouldn't let me log into my user. I don't think it's necessary tho

Most definitely a problem with my NixOS config, given the fact that @qubitnano can't reproduce on the same setup. If there's anything specific anyone needs to know about my config, HMU, I'll regularly reload this page.

Is it still worth it opening an issue on [tetrio/issues](https://github.com/tetrio/issues)?
