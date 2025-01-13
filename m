From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pv: 1.9.25 -> 1.9.27
Date: Mon, 13 Jan 2025 14:18:10 +0000
Message-ID: <373344.r2546753410@nixpkgs.nixlore.dev>
In-Reply-To: <373344@nixpkgs.nixlore.dev>
References: <373344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373344#pullrequestreview-2546753410
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/130595eba61081acde9001f43de3248d8888ac4a/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on *x86-64*
- [x] executables tested on *x86-64*
- [ ] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

##### Comments

Tested after cherry-picking the commit onto [a recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/130595eba61081acde9001f43de3248d8888ac4a), with default behaviour and also two pv instances with `-cN`: Looks reasonable! I approve, can be merged.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
