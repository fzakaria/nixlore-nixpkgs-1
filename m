From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 400 -> 401
Date: Tue, 08 Jul 2025 15:26:25 +0000
Message-ID: <422860.r2998151892@nixpkgs.nixlore.dev>
In-Reply-To: <422860@nixpkgs.nixlore.dev>
References: <422860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422860#pullrequestreview-2998151892
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/1fd8bada0b6117e6c7eb54aad5813023eed37ccb/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified
- [x] the motives for any special packaging choices are documented
- [ ] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

More, tested after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/1fd8bada0b6117e6c7eb54aad5813023eed37ccb):

- [x] `xterm.tests` build/pass
- [x] quick test: `xterm` works fine, respects color settings in `.Xresources`

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
