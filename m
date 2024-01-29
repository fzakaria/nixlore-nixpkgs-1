From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: enable vulkan in small variant
Date: Mon, 29 Jan 2024 11:15:58 +0000
Message-ID: <281753.c1914478421@nixpkgs.nixlore.dev>
In-Reply-To: <281753@nixpkgs.nixlore.dev>
References: <281753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281753#issuecomment-1914478421
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Opened https://trac.ffmpeg.org/ticket/10809#ticket

Anyway, can't we just enable libplacebo as well?
[Arch enables it](https://gitlab.archlinux.org/archlinux/packaging/packages/ffmpeg/-/blob/main/PKGBUILD?ref_type=heads#L187).
[Fedora enables it.](https://src.fedoraproject.org/rpms/ffmpeg/blob/rawhide/f/ffmpeg.spec#_632)
[OpenSuse enables it](https://build.opensuse.org/package/view_file/openSUSE:Factory/ffmpeg-6/ffmpeg-6.spec).
[Debian too](https://salsa.debian.org/multimedia-team/ffmpeg/-/blob/debian/master/debian/rules?ref_type=heads#L167).
And it includes a ton of useful filters: https://ffmpeg.org/ffmpeg-filters.html#libplacebo
