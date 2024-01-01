From: "xytovl" <xytovl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wivrn: init at 0.10.1
Date: Mon, 01 Jan 2024 20:45:27 +0000
Message-ID: <278126.c1873474235@nixpkgs.nixlore.dev>
In-Reply-To: <278126@nixpkgs.nixlore.dev>
References: <278126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278126#issuecomment-1873474235
X-GitHub-Login: xytovl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use nix, but for Gentoo here is the ebuild I wrote:
https://gitweb.gentoo.org/repo/proj/guru.git/tree/media-libs/wivrn/wivrn-0.10.1.ebuild

https://github.com/Meumeu/WiVRn/releases/download/v${PV}/server-build-deps.tar.xz has all the server dependencies for FetchContent of a given release (starting 0.10). Currently this is monado and boost::pfr.

The use case for wivrn-server and wivrn-client are quite different, and client on Linux is very limited right now. I would recommend only building server (`-DWIVRN_BUILD_CLIENT=OFF`)
