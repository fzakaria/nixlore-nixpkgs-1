From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer{,-bin}: 2024.1224.1 -> 2025.101.0
Date: Sun, 05 Jan 2025 20:36:45 +0000
Message-ID: <369925.c2571744131@nixpkgs.nixlore.dev>
In-Reply-To: <369925@nixpkgs.nixlore.dev>
References: <369925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369925#issuecomment-2571744131
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> working great. Not related to the update per-se but the game runs extremely poorly with `OSU_SDL3=1` and `SDL_VIDEO_DRIVER=wayland` set which makes the game run using SDL3 and through native wayland respectively. Some errors about `libEGL warning: egl: failed to create dri2 screen` show up with this combo, which works fine for me under Arch Linux.

~~@Fxzzi maybe this is what you're looking for: https://github.com/NixOS/nixpkgs/pull/363908~~

Edit: I just realized you already did what the linked PR does

@trueNAHO is it working well on wayland for you?
