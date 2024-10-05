From: "Nabile-Rahmani" <Nabile-Rahmani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ryujinx has been removed. Need to decide next steps.
Date: Sat, 05 Oct 2024 23:16:24 +0000
Message-ID: <345758.c2395223144@nixpkgs.nixlore.dev>
In-Reply-To: <345758@nixpkgs.nixlore.dev>
References: <345758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345758#issuecomment-2395223144
X-GitHub-Login: Nabile-Rahmani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, they won't go anywhere there :)

The [git repo I got from archive.org](https://archive.org/details/ryujinx-a-2c-0035013-entire-git-history.tar) from which I regenerated the tarballs seems 99.94% pristine (SHA256: `b4e3aa518a05ce44c33298b83829f2ce27b98fcc3d5774ed7479cc9679782b82`).

Thanks to your maintenance efforts and the package's SHA256 hashes, we can be reasonably confident that the repository history up to 1.1.1401 is untampered, leaving us with merely two commits to audit if we're paranoid.

```
* a2c00350 (HEAD -> master, tag: 1.1.1403, origin/master, origin/HEAD) Update audio renderer to REV13: Add support for compressor statistics and volume reset (#7372)
* 7d158acc (tag: 1.1.1402) Do not try to create a texture pool if shader does not use textures (#7379)
* 5dbba07e (tag: 1.1.1401) sdl: set app name (#7370)

21 files changed, 353 insertions(+), 89 deletions(-)
```

Of course, we wouldn't even need to question anything had the commits been cryptographically signed.

I can't thank you enough for resisting this anti-consumer intimidation against a brilliant piece of engineering.

I don't want my games nor all these years of effort to go to waste, and mirroring Atemu's thoughts, am hoping maintenance on this solid software will be smooth sailing for years to come.

Heck, I hope I'd be able to lend a hand in case stuff breaks.

Can we please defuse the removal PR ? :)
