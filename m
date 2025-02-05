From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [egl, nvidia] `osu-lazer` returns `libEGL warning: egl: failed to create dri2 screen`
Date: Wed, 05 Feb 2025 15:21:25 +0000
Message-ID: <372135.c2637226691@nixpkgs.nixlore.dev>
In-Reply-To: <372135@nixpkgs.nixlore.dev>
References: <372135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372135#issuecomment-2637226691
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

osu!lazer uses sdl2 by default, and sdl3 can be enabled with the OSU_SDL3=1 environment variable.

Weird that yours worked before 30th Jan, mine didn't work since I installed nixOS in early Jan.
