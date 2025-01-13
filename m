From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asterisk: 20.11.0 -> 20.11.1
Date: Mon, 13 Jan 2025 14:20:03 +0000
Message-ID: <373356.r2546759561@nixpkgs.nixlore.dev>
In-Reply-To: <373356@nixpkgs.nixlore.dev>
References: <373356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373356#pullrequestreview-2546759561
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

More:

- [x] used asterisk with iaxmodem client to send/receive some faxes
- [x] used dialplan functions `Busy`, `Wait`, `Answer`, `Playback`, `Goto`, `Dial`

##### Comments

Only tested versions 18 and 20, after cherry-picking the commit onto [a recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/130595eba61081acde9001f43de3248d8888ac4a).  Everything works as expected, this can be merged!

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
