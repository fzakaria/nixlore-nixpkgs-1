From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add lcms2 option
Date: Sun, 14 Jul 2024 03:02:26 +0000
Message-ID: <326926.c2227177833@nixpkgs.nixlore.dev>
In-Reply-To: <326926@nixpkgs.nixlore.dev>
References: <326926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326926#issuecomment-2227177833
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this something that should perhaps be enabled in regular ffmpeg?

I'm not sure. Here's what I found in other distros:

- Arch: [not mentioned in the PKGBUILD](https://gitlab.archlinux.org/archlinux/packaging/packages/ffmpeg/-/blob/main/PKGBUILD?ref_type=heads), so presumably disabled by default; [ffmpeg-full in the AUR does have it enabled](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=ffmpeg-full#n220)
- Debian: [not mentioned in the control files](https://packages.debian.org/bookworm/ffmpeg), so I'm guessing it's disabled by default; this is also the case on [Ubuntu](https://packages.ubuntu.com/noble/ffmpeg)
- Fedora: [seems to be enabled by default](https://src.fedoraproject.org/rpms/ffmpeg/blob/rawhide/f/ffmpeg.spec#_50), excluding RHEL 9
- Gentoo: [has a USE flag to enable it](https://gitweb.gentoo.org/repo/gentoo.git/tree/media-video/ffmpeg/ffmpeg-7.0.1.ebuild), but doesn't seem to be enabled by default (I think, I'm not familiar with ebuilds)
- Homebrew: [not enabled by default](https://github.com/Homebrew/homebrew-core/blob/e2d7f1db59bb5599918f9d913a8c3b2701a26ed7/Formula/f/ffmpeg.rb#L101)
