From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser: 13.5.7 -> 14.0
Date: Fri, 25 Oct 2024 10:25:25 +0000
Message-ID: <347698.c2437431494@nixpkgs.nixlore.dev>
In-Reply-To: <347698@nixpkgs.nixlore.dev>
References: <347698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347698#issuecomment-2437431494
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://github.com/NixOS/nixpkgs/tree/2768c7d042a37de65bb1b5b3268fc987e534c49d/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86-64
- [x] executables tested on x86-64
- [x] all depending packages build
- [ ] ~~patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed~~
- [ ] ~~patches that are remotely available are fetched rather than vendored~~

##### Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tor-browser

##### Comments

Tested (on a NixOS 24.05 plasma5 desktop with fresh HOME directory) after cherry-picking onto [recent nixos-unstable](https://github.com/NixOS/nixpkgs/tree/2768c7d042a37de65bb1b5b3268fc987e534c49d): Program starts and looks familiar, connects successfully, and https://check.torproject.org claims we are connected to the tor network.
