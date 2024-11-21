From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 6.2.5.* -> 6.2.10.*
Date: Thu, 21 Nov 2024 14:47:54 +0000
Message-ID: <357599.c2491430153@nixpkgs.nixlore.dev>
In-Reply-To: <357599@nixpkgs.nixlore.dev>
References: <357599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357599#issuecomment-2491430153
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://github.com/NixOS/nixpkgs/tree/23e89b7da85c3640bbc2173fe04f4bd114342367/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on *x86-64*
- [x] executables tested on *x86-64*
- [x] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

Also: Successfully tested video conferencing (on Xorg/pulseaudio-desktop) with screen sharing after cherry-picking the commit onto [current nixos-unstable](https://github.com/NixOS/nixpkgs/tree/23e89b7da85c3640bbc2173fe04f4bd114342367).

##### Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- zoom-us

##### Comments

Given that Zoom occasionally prevents older clients from entering a room hosted by a newer client, it might be worthwhile to backport this to stable release(s).
