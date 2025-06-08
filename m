From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SDL2_classic{,_ttf,_image,_mixer}: drop
Date: Sun, 08 Jun 2025 08:59:30 +0000
Message-ID: <409013.c2953783011@nixpkgs.nixlore.dev>
In-Reply-To: <409013@nixpkgs.nixlore.dev>
References: <409013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409013#issuecomment-2953783011
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you actually need SDL2_classic for something, you could have stepped up years ago

I never needed _changes_ to it (which is my point — I care about working and not changing and I do not consider maintenance happening a good thing), if it stopped building for long enough to hit my rarer-than-should-be fulll upgrades, that would prompt me to fix the build.

Whether I will find a localisable enough RenPy crash to report, we'll see.  (Also noting to check whether Nixpkgs is up to date with sdl2-compat before reporting, because the fixes do happen upstream all the time)
