From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] [Backport release-24.11] deepin desktop environment: 2024.12 update
Date: Mon, 06 Jan 2025 09:35:28 +0000
Message-ID: <371369.c2572726204@nixpkgs.nixlore.dev>
In-Reply-To: <371369@nixpkgs.nixlore.dev>
References: <371369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371369#issuecomment-2572726204
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`deepin.dtk6core` build [got broken](https://hydra.nixos.org/build/283916989/nixlog/4/tail), most likely after update of qt6 in PR #363695.  Picking the update in fe7eff0b925b seems to have fixed all deepin builds, but... I expect it's up to @wineee whether more of these updates are better to pick as well to 24.11.

The whole thing is in PR https://github.com/NixOS/nixpkgs/pull/369690 now, but that will most likely get into `nixos-24.11` within days.
