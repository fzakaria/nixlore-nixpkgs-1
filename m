From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MPV: does not check for userscripts from `/etc/mpv/scripts/`
Date: Sat, 12 Jul 2025 00:40:28 +0000
Message-ID: <397333.c3064431652@nixpkgs.nixlore.dev>
In-Reply-To: <397333@nixpkgs.nixlore.dev>
References: <397333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397333#issuecomment-3064431652
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it doesn't fix it. mpv is still typing to install something to `/etc`...

I'm wondering how it works on arch. Do they just not notice this file leaking? They don't seem do to anything special to contain it. https://gitlab.archlinux.org/archlinux/packaging/packages/mpv/-/blob/main/PKGBUILD?ref_type=heads
