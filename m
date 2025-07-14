From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xscreensaver: 6.11 -> 6.12
Date: Mon, 14 Jul 2025 14:39:57 +0000
Message-ID: <424851.r3016641431@nixpkgs.nixlore.dev>
In-Reply-To: <424851@nixpkgs.nixlore.dev>
References: <424851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424851#pullrequestreview-3016641431
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/9807714d6944a957c2e036f84b0ff8caf9930bc0/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified
- [x] the motives for any special packaging choices are documented
- [ ] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

More, tested after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree//9807714d6944a957c2e036f84b0ff8caf9930bc0):

- [x] screen lock/unlock works when used in Xfce
- [x] account without password works as expected (screensaver starts, but touching keyboard immediatelly unlocks)

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
