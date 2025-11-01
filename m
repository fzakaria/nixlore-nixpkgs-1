From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [egl, nvidia] `osu-lazer` returns `libEGL warning: egl: failed to create dri2 screen`
Date: Sat, 01 Nov 2025 17:08:03 +0000
Message-ID: <372135.c3476564190@nixpkgs.nixlore.dev>
In-Reply-To: <372135@nixpkgs.nixlore.dev>
References: <372135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372135#issuecomment-3476564190
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it has to be something wrong with packaging, as `osu-lazer` (no -bin) works correctly under `SDL_VIDEODRIVER=wayland`, it doesn't fallback to vulkan.

can confirm this behaviour. the built package does work fine.
