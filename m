From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 6.2.0.1855 -> 6.2.3.2056
Date: Fri, 04 Oct 2024 13:05:33 +0000
Message-ID: <345819.c2393665671@nixpkgs.nixlore.dev>
In-Reply-To: <345819@nixpkgs.nixlore.dev>
References: <345819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345819#issuecomment-2393665671
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://github.com/NixOS/nixpkgs/tree/27e30d177e57d912d614c88c622dcfdb2e6e6515/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86-64
- [x] executables tested on x86-64
- [x] all depending packages build

Not applicable here:

- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

More:

- [x] tested ordinary video conference (audio/video, also screensharing)
- [x] tested one-to-one and group chat functionality

Tested after cherry-picking the commit onto [recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/27e30d177e57d912d614c88c622dcfdb2e6e6515), within a Plasma5 environment on X11 with PulseAudio on a NixOS 24.05 machine.

##### Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- zoom-us

##### Comments

No objections, I approve.

Given that old versions tend to become incompatible with conferences hosted by newer versions, it might even be worthwhile to backport that pull request to current NixOS stable.
