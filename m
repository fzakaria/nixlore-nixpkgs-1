From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icewm: 3.6.0 -> 3.7.0
Date: Mon, 24 Feb 2025 19:03:38 +0000
Message-ID: <384394.r2638168732@nixpkgs.nixlore.dev>
In-Reply-To: <384394@nixpkgs.nixlore.dev>
References: <384394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384394#pullrequestreview-2638168732
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/0196c0175e9191c474c26ab5548db27ef5d34b05/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on *x86-64*
- [x] executables tested on *x86-64*
- [ ] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

More:

- [x] `nixosTests.{lightdm,sddm,xrdp}` build/pass (these seem to use IceWM in one way or another)
- [x] looks OK in VBox
- [x] localization works

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
