From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 6.2.3.2056 -> 6.2.5.2440
Date: Mon, 28 Oct 2024 11:29:14 +0000
Message-ID: <351579.c2441324898@nixpkgs.nixlore.dev>
In-Reply-To: <351579@nixpkgs.nixlore.dev>
References: <351579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351579#issuecomment-2441324898
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://github.com/NixOS/nixpkgs/tree/18536bf04cd71abd345f9579158841376fdd0c5a/pkgs#package-updates

##### Reviewed points

Tested after cherry-picking the commit onto [recent nixos-unstable](https://github.com/NixOS/nixpkgs/tree/18536bf04cd71abd345f9579158841376fdd0c5a/pkgs)

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86-64
- [x] executables tested on x86-64
- [x] all depending packages build (none!)
- [ ] ~~patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed~~
- [ ] ~~patches that are remotely available are fetched rather than vendored~~

##### Comments

Tested chat functionality and ordinary video conference.  Looks good, can be merged!
