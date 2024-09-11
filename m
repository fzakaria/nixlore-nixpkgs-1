From: "nyanmisaka" <nyanmisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg > 6.0 should have oneVPL enabled
Date: Wed, 11 Sep 2024 09:07:35 +0000
Message-ID: <303074.c2343076536@nixpkgs.nixlore.dev>
In-Reply-To: <303074@nixpkgs.nixlore.dev>
References: <303074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303074#issuecomment-2343076536
X-GitHub-Login: nyanmisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the input @nyanmisaka.
> 
> I am now convinced that this is a good idea. I'd like to invite interested users to create a PR against staging that flips the defaults to enable VPL. I'd then need somebody with a legacy GPU to confirm that the result still works for them and then we can merge.

At least from Jellyfin's perspective, we switched to VPL a year ago and ship both runtimes with no reported regressions. I also have 7th and 12th Gen to test and develop our FFmpeg fork.

Also, [Arch Linux](https://gitlab.archlinux.org/archlinux/packaging/packages/ffmpeg/-/blob/main/PKGBUILD?ref_type=heads#L200) and even [Debian/Ubuntu](https://salsa.debian.org/multimedia-team/ffmpeg/-/blob/debian/master/debian/rules?ref_type=heads#L78-L79) have made the switch.
