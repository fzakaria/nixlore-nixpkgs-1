From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xterm: 397 -> 399
Date: Wed, 21 May 2025 09:59:00 +0000
Message-ID: <398215.r2857087012@nixpkgs.nixlore.dev>
In-Reply-To: <398215@nixpkgs.nixlore.dev>
References: <398215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398215#pullrequestreview-2857087012
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/2795c506fe8fb7b03c36ccb51f75b6df0ab2553f/pkgs#package-updates

(again, due to [recent update of the branch](https://github.com/NixOS/nixpkgs/pull/398215#event-17746136852))

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [ ] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

More (tested after cherry-picking both commits onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/2795c506fe8fb7b03c36ccb51f75b6df0ab2553f)):

- [x] `xterm.tests` build/pass
- [x] quick test: xterm works fine, respects color settings in `.Xresources`

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
