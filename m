From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: added initial linux support
Date: Fri, 23 Feb 2024 15:33:13 +0000
Message-ID: <290731.c1961542995@nixpkgs.nixlore.dev>
In-Reply-To: <290731@nixpkgs.nixlore.dev>
References: <290731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290731#issuecomment-1961542995
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, the [arch build](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=warp-terminal) unpacks the pacman build and requires `depends=('curl' 'fontconfig' 'libegl' 'libx11' 'libxcb' 'libxcursor' 'libxi' 'libxkbcommon-x11' 'xdg-utils' 'zlib')`.

So that means there's less duplication of binaries, which would be better.
