From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asterisk: 20.9.3 -> 20.11.0
Date: Fri, 13 Dec 2024 11:27:54 +0000
Message-ID: <364368.c2541239345@nixpkgs.nixlore.dev>
In-Reply-To: <364368@nixpkgs.nixlore.dev>
References: <364368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364368#issuecomment-2541239345
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://github.com/NixOS/nixpkgs/tree/a73246e2eef4c6ed172979932bc80e1404ba2d56/pkgs#package-updates

##### Reviewed points

Everything tested after cherry-picking the commit onto [recent nixos-unstable](https://github.com/NixOS/nixpkgs/commit/a73246e2eef4c6ed172979932bc80e1404ba2d56):

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86-64
- [x] executables tested on x86-64
- [x] all depending packages build

not touched by this pull request:

- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

more tests:

- [x] used asterisk with iaxmodem client to send/receive some faxes
- [x] used dialplan functions `Busy`, `Wait`, `Answer`, `Playback`, `Goto`, `Dial`

##### Comments

Only tested version 18 (this pull request apparently updates all versions supported by nixpkgs).

Looks good, I approve, can be merged!
