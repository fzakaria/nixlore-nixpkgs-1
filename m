From: "jyothisv" <jyothisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_losslesscut-bin_3.58.0_=E2=86=92_3.59.1?=
Date: Sat, 24 Feb 2024 02:55:30 +0000
Message-ID: <286569.c1962227553@nixpkgs.nixlore.dev>
In-Reply-To: <286569@nixpkgs.nixlore.dev>
References: <286569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286569#issuecomment-1962227553
X-GitHub-Login: jyothisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi! Thanks for reminding, and sorry for late response.
> 
> I just submitted a PR (#290953) that tries to automate the update of `losslesscut-bin`. Please take a look. (If merged, r-ryantm should be able to do the update from now on. User can update it through `nix-shell nix-shell maintainers/scripts/update.nix --argstr package losslesscut-bin` or create an update commit through `nix-shell maintainers/scripts/update.nix --argstr package losslesscut-bin --argstr commit true`).
> 
> If you need the update now, I'll open another PR that updates `losslesscut-bin`.

Appreciate it! I can wait until the PR is merged, no problem.
