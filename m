From: "Ghabry" <Ghabry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liblcf: 0.8 -> 0.8.1; easyrpg-player: 0.8 -> 0.8.1.1; libretro.easyrpg: 0.8-unstable-2023-04-29 -> 0.8.1.1
Date: Wed, 11 Jun 2025 18:12:58 +0000
Message-ID: <415861.c2963747694@nixpkgs.nixlore.dev>
In-Reply-To: <415861@nixpkgs.nixlore.dev>
References: <415861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415861#issuecomment-2963747694
X-GitHub-Login: Ghabry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update. Not much to add.

easyrpg-player (and libretro) 0.8.1.1 were released a week ago.

About SDL: If you want you can use ``-DPLAYER_TARGET_PLATFORM=SDL3`` to use SDL3. Fedora already does this.

This will become the default in the next release.
