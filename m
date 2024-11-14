From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uvloop: use system libuv
Date: Thu, 14 Nov 2024 17:28:20 +0000
Message-ID: <351870.c2477015500@nixpkgs.nixlore.dev>
In-Reply-To: <351870@nixpkgs.nixlore.dev>
References: <351870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351870#issuecomment-2477015500
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The prior art also relies on patching fwiw:
- Fedora: https://src.fedoraproject.org/rpms/python-uvloop/blob/rawhide/f/python-uvloop.spec#_39
- Gentoo: https://gitweb.gentoo.org/repo/gentoo.git/tree/dev-python/uvloop/uvloop-0.21.0.ebuild#n42
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/python-uvloop/-/blob/main/PKGBUILD?ref_type=heads#L34
- openSUSE: https://build.opensuse.org/projects/openSUSE:Factory/packages/python-uvloop/files/python-uvloop.spec?expand=1
