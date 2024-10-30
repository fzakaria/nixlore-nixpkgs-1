From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.citra: fix broken build (ffmpeg -> ffmpeg_6)
Date: Wed, 30 Oct 2024 14:36:13 +0000
Message-ID: <352220.c2447364978@nixpkgs.nixlore.dev>
In-Reply-To: <352220@nixpkgs.nixlore.dev>
References: <352220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352220#issuecomment-2447364978
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream Citra is a dead project so I worry somewhat that this will never be fixed. Actually, I’m somewhat surprised that we carry this fork that has been [basically untouched all year](https://github.com/libretro/citra/commits/master) and is behind where upstream Citra was when we dropped it in https://github.com/NixOS/nixpkgs/pull/293312.
> 
> An active‐until‐yesterday(!) fork of Citra, used by things like the AUR package, merged an FFmpeg 7 compatibility PR:  https://github.com/PabloMK7/citra/pull/248. If we’re keeping this package but not actual Citra – though it seems a little odd to me given that development is more inactive than Citra or its forks – then we should probably apply that PR instead. I would prefer vendoring it in that case, given that the repository is now archived.

I have no strong feelings for us to switch to this fork. The only reason I think we never switch is because nobody bothered to open a PR.
