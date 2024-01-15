From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yubikey-manager-qt: fix build
Date: Mon, 15 Jan 2024 03:45:16 +0000
Message-ID: <280995.r1820688763@nixpkgs.nixlore.dev>
In-Reply-To: <280995@nixpkgs.nixlore.dev>
References: <280995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280995#pullrequestreview-1820688763
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] Tested compilation of all packages that depend on this change using nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD". Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)

1 package built:
yubikey-manager-qt

Result of `nixpkgs-review pr 280995` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- yubikey-manager-qt

- [x] Tested basic functionality of all binary files (usually in ./result/bin/)

Tested with YubiKey 4

Reviewed-by: Cryolitia <Cryolitia@users.noreply.github.com>
