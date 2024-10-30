From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.citra: fix broken build (ffmpeg -> ffmpeg_6)
Date: Wed, 30 Oct 2024 15:31:09 +0000
Message-ID: <352220.c2447559176@nixpkgs.nixlore.dev>
In-Reply-To: <352220@nixpkgs.nixlore.dev>
References: <352220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352220#issuecomment-2447559176
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure we can switch to it, since this is a libretro fork and I don’t know that Citra ever supported libretro itself. We removed Citra proper and this libretro version is behind upstream Citra, so it surprises me that we’re choosing to still carry this, but if we do then we should try to apply the FFmpeg 7 PR from the Citra fork I linked.

Oh ok, I thought this fork supported libretro.

In this case, I am fine either using the ffmpeg embedded in libretro/citra itself or backporting the ffmpeg patches if possible.
