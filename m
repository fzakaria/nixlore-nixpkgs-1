From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: #365711 causes EGL to break in sway when using nvidia
Date: Tue, 07 Jan 2025 13:43:22 +0000
Message-ID: <371697.c2575327454@nixpkgs.nixlore.dev>
In-Reply-To: <371697@nixpkgs.nixlore.dev>
References: <371697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371697#issuecomment-2575327454
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar issue regarding egl on hyprland. Running eglinfo and osu-lazer through wayland go on about some stuff about not being able to create a dri2 screen. I left more info [here](https://github.com/NixOS/nixpkgs/pull/369925#issuecomment-2571738000)

My nvidia config is shown here: https://gitlab.com/fazzi/nixohess/-/blob/main/hosts/fazziPC/nvidia/default.nix

is there something i have not configured correctly or anything I'm missing? I tried also adding egl-wayland as a package which didn't help.

Using latest drivers 565.77.
