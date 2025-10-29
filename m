From: "rszyma" <rszyma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [egl, nvidia] `osu-lazer` returns `libEGL warning: egl: failed to create dri2 screen`
Date: Wed, 29 Oct 2025 23:37:39 +0000
Message-ID: <372135.c3465124547@nixpkgs.nixlore.dev>
In-Reply-To: <372135@nixpkgs.nixlore.dev>
References: <372135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372135#issuecomment-3465124547
X-GitHub-Login: rszyma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it has to be something wrong with packaging, as `osu-lazer` (no -bin) works correctly under `SDL_VIDEODRIVER=wayland`, it doesn't fallback to vulkan.

~~Wild guess, but `osu-lazer-bin` uses bwrap, maybe driver paths not something not being bind-mounted correctly somehow?~~
