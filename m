From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [egl, nvidia] `osu-lazer` returns `libEGL warning: egl: failed to create dri2 screen`
Date: Wed, 08 Jan 2025 16:09:59 +0000
Message-ID: <372135.c2578060637@nixpkgs.nixlore.dev>
In-Reply-To: <372135@nixpkgs.nixlore.dev>
References: <372135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372135#issuecomment-2578060637
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your reply!!

Yeah you are right, selecting the vulkan renderer within osu-lazer does make the game use my nvidia gpu correctly.

However, I have another issue regarding the vulkan renderer which made it also unusable on Arch Linux. when playing for about 20 or 30 seconds, if i escape and quit out of the map sometimes the entire game and my compositor (Hyprland) locks up. It looks like an nvidia issue since I tried the game on my laptop with the vulkan renderer and that worked completely fine.

This isn't a packaging issue or anything on your end though, just another nvidia issue for the record books.

Would there be no way to just disable llvmpipe outright? Then I can use opengl on osu-lazer, with wayland, sdl3, and hardware accel. How come the llvmpipe driver isn't shown on arch linux or used there? Do they disable it if the nvidia drivers are enabled? If that is the case, maybe we should do the same?
