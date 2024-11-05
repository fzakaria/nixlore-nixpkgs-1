From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modrinth Freezes at `pnpm build`
Date: Tue, 05 Nov 2024 20:34:26 +0000
Message-ID: <352586.c2458103184@nixpkgs.nixlore.dev>
In-Reply-To: <352586@nixpkgs.nixlore.dev>
References: <352586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352586#issuecomment-2458103184
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I couldn't reproduce the issue with `NIXPKGS_ALLOW_UNFREE=1 nom build nixpkgs/2d2a9ddbe3f2c00747398f3dc9b05f7f2ebb0f53#modrinth-app --impure` (commit rev taken from your dotfiles flake update), if you try again it should download it from the binary cache rather than build it locally.
> > I have no idea why pnpm/turbo was just doing nothing.
> 
> This depends on the build machine, not on the derivation. This is why this fails/builds on some machines, but not on others. As @FliegendeWurst said, the other issue has more info

Specs are:

CPU: AMD Ryzen 3 3200g.
Motherboard: B450 MH dash
Disk: Seagate ST2000DM008 2TB 3.5-inch Hard Drive BarraCuda HDD 3.5"
