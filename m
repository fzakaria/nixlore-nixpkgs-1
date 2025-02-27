From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [egl, nvidia] `osu-lazer` returns `libEGL warning: egl: failed to create dri2 screen`
Date: Thu, 27 Feb 2025 18:01:08 +0000
Message-ID: <372135.c2688708953@nixpkgs.nixlore.dev>
In-Reply-To: <372135@nixpkgs.nixlore.dev>
References: <372135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372135#issuecomment-2688708953
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello again, quick update. This may be a packaging issue with osu-lazer-bin.

As we tested before, i used that env var which would force the renderer to Vulkan. On the nixpkgs osu-lazer-bin we know this, however when I tried out the osu lazer package from nix-gaming (https://github.com/fufexan/nix-gaming) it seems to work perfectly!

![Image](https://github.com/user-attachments/assets/5831d7c8-a83d-4c3d-b486-2d94d8cf0526)

renderer is opengl, with full hw accel.
