From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icewm: 3.7.3 -> 3.7.4
Date: Wed, 30 Apr 2025 14:21:49 +0000
Message-ID: <402970.r2807250354@nixpkgs.nixlore.dev>
In-Reply-To: <402970@nixpkgs.nixlore.dev>
References: <402970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402970#pullrequestreview-2807250354
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/46e634be05ce9dc6d4db8e664515ba10b78151ae/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on *x86-64*
- [x] executables tested on *x86-64*
- [ ] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

More (tested after cherry-picking onto [recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/46e634be05ce9dc6d4db8e664515ba10b78151ae)):

- [x] `nixosTests.{lightdm,sddm,xrdp}` build/pass (these seem to use IceWM in one way or another)
- [x] looks OK in VBox
- [x] localization works

##### Comments

`nixfmt-check` fails and I can't find the reason, but I'm quite sure it's unrelated to the pull request at hand.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
