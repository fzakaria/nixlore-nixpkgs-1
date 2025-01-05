From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer{,-bin}: 2024.1224.1 -> 2025.101.0
Date: Sun, 05 Jan 2025 20:10:24 +0000
Message-ID: <369925.c2571738000@nixpkgs.nixlore.dev>
In-Reply-To: <369925@nixpkgs.nixlore.dev>
References: <369925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369925#issuecomment-2571738000
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

working great. Not related to the update per-se but the game runs extremely poorly with `OSU_SDL3=1` and `SDL_VIDEO_DRIVER=wayland` set which makes the game run using SDL3 and through native wayland respectively. Some errors about `libEGL warning: egl: failed to create dri2 screen` show up with this combo, which works fine for me under Arch Linux.
