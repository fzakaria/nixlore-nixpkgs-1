From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpv: 0.39.0 -> 0.40.0
Date: Thu, 27 Mar 2025 11:26:59 +0000
Message-ID: <393399.r2720951621@nixpkgs.nixlore.dev>
In-Reply-To: <393399@nixpkgs.nixlore.dev>
References: <393399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393399#pullrequestreview-2720951621
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/698214a32beb4f4c8e3942372c694f40848b360d/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on *x86-64* (after cherry-picking onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/698214a32beb4f4c8e3942372c694f40848b360d))
- [ ] executables tested on *x86-64*
- [ ] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

More (built after cherry-picking onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/698214a32beb4f4c8e3942372c694f40848b360d), used on X11 display on current NixOS 24.11):

- [x] `mpv {path-to-mpeg2-file}` works with audio and video
- [x] `mpv dvb://{channel-via-dvb-adapter}` works with audio and video
- [x] `mpv {youtube-url}` works with audio and video

##### Comments

Just a note to the author @SchweGELBin : The author name and email fields of the three commits are filled a bit inconsistently.  I'm not sure if this is intended, so I'd like to make you aware of this.

Otherweise this looks good and it works for me!

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
