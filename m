From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SDL2_classic{,_ttf,_image,_mixer}: drop
Date: Sat, 07 Jun 2025 22:23:56 +0000
Message-ID: <409013.c2953156790@nixpkgs.nixlore.dev>
In-Reply-To: <409013@nixpkgs.nixlore.dev>
References: <409013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409013#issuecomment-2953156790
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that there are still outstanding known incompatibilities https://github.com/libsdl-org/sdl2-compat/issues/476 https://github.com/libsdl-org/sdl2-compat/issues/425 , was it a good idea to drop it? If anything, makes checking _if_ the issue is just because of sdl2-compat harder.
