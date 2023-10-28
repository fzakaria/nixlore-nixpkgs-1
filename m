From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: use system compression programs
Date: Sat, 28 Oct 2023 12:11:07 +0000
Message-ID: <263848.c1783792504@nixpkgs.nixlore.dev>
In-Reply-To: <263848@nixpkgs.nixlore.dev>
References: <263848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263848#issuecomment-1783792504
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving the binaries into PATH didn't break anything but I've been testing if all those compression algorithms and archive formats actually work

- [x] zip
- [x] brotli
- [x] zstd
- [x] xz
- [x] bzip2
- [x] gzip
- [x] iso
- [x] zpaq
- [x] wim
- [x] tar
- [ ] deb (somehow fails at extracting, but can open in file manager)
- [x] 7z
- [x] split
- [ ] arc (couldn't create archive, no error logs)
- [x] pea
- [x] jar

## not tested

- sfx
- ACE
- ARJ
- CAB
- CHM
- CPIO
- LHA/LZH
- NSIS
- OOo
- RAR (creating not tested, but extracting)
- RPM
- ZIPX

these are all listed in the *about* of [it's repository](https://github.com/peazip/PeaZip) but there are more in [this peazip help document](https://github.com/peazip/PeaZip/releases/download/9.5.0/peazip_help.pdf).
