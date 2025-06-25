From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyglet: add darwin support
Date: Wed, 25 Jun 2025 11:08:48 +0000
Message-ID: <418779.rc2166451449@nixpkgs.nixlore.dev>
In-Reply-To: <418779.rc2166278540@nixpkgs.nixlore.dev>
References: <418779@nixpkgs.nixlore.dev> <418779.rc2166278540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418779#discussion_r2166451449
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyglet/default.nix b/pkgs/development/python-modules/pyglet/default.nix
> @@ -41,51 +42,81 @@ buildPythonPackage rec {
> [...]
> -              elif name == 'Xi':
> -                  path = '${xorg.libXi}/lib/libXi${ext}'
> -              elif name == 'Xinerama':
> -                  path = '${xorg.libXinerama}/lib/libXinerama${ext}'
> -              elif name == 'Xxf86vm':
> -                  path = '${xorg.libXxf86vm}/lib/libXxf86vm${ext}'
> -              elif name == 'harfbuzz':
> -                  path = '${harfbuzz}/lib/libharfbuzz${ext}'

I believe that may have been an accident. Sorry. Restoring it.
