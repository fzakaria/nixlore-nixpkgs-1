From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: add snapper opts
Date: Fri, 21 Jun 2024 07:26:06 +0000
Message-ID: <321237.c2182166050@nixpkgs.nixlore.dev>
In-Reply-To: <321237@nixpkgs.nixlore.dev>
References: <321237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321237#issuecomment-2182166050
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm using: https://marketplace.visualstudio.com/items?itemName=jnoortheen.nix-ide

IMO this extension should have `nixfmt` replaced with `nixfmt-rfc-style`.

> But will revert for nixfmt-rfc-style

`nixfmt-rfc-style` is currently the official one.

Code-wise your PR is good.

Still, commit messages are ending with a `.` and that's not usual:

![image](https://github.com/NixOS/nixpkgs/assets/5861043/7eea77e8-a1a5-4bee-b4fb-3f1da5806fa8)

From: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions

> For consistency, there should not be a period at the end of the commit message's summary line (the first line of the commit message).
