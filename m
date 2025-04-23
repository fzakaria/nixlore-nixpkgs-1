From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/hyprland:_bump_of_nixpkgs_causes_`error:_=E2=80=98mkI?= =?utf-8?q?f=E2=80=99_called_with_a_non-Boolean_condition`?=
Date: Wed, 23 Apr 2025 18:03:08 +0000
Message-ID: <400287.c2825105181@nixpkgs.nixlore.dev>
In-Reply-To: <400287@nixpkgs.nixlore.dev>
References: <400287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400287#issuecomment-2825105181
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is already landed in `release-24.11` and `nixos-24.11-small`, but not in `nixos-24.11` which runs a different set of tests in hydra. Having one working and another not could just be that your nixpkgs instances come from different branches. I believe everything is going to be fixed in probably less than 72 hours, once the PR has been merged everywhere.

It's also possible to use `nixos-24.11-small` in the meanwhile. It has all packages despite its name - just fewer cached ones. See https://wiki.nixos.org/wiki/Channel_branches#The_official_channels for a better explanation.
