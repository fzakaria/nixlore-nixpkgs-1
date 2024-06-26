From: "abdennourzahaf" <abdennourzahaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_hubstaff_1.6.13-269829b4_=E2=86=92_1.6.23-5?= =?utf-8?q?c646160?=
Date: Wed, 26 Jun 2024 01:06:51 +0000
Message-ID: <322533.c2190323396@nixpkgs.nixlore.dev>
In-Reply-To: <322533@nixpkgs.nixlore.dev>
References: <322533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322533#issuecomment-2190323396
X-GitHub-Login: abdennourzahaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there is already a [passthru.updateScript](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/hubstaff/default.nix#L58) but it's not getting triggered.
[My overlay](https://github.com/abdennourzahaf/dotfiles/blob/master/overlays/hubstaff.nix) if it helps.
