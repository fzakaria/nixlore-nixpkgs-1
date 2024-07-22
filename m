From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs updater: trivialBuild -> melpaBuild
Date: Mon, 22 Jul 2024 12:12:22 +0000
Message-ID: <329008.c2242806858@nixpkgs.nixlore.dev>
In-Reply-To: <329008@nixpkgs.nixlore.dev>
References: <329008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329008#issuecomment-2242806858
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it is useful, my setup is on Bitbucket: https://bitbucket.org/anderson_torres/etc/src/trunk/

Oh, please delete `nix.channel.enable = false`.  It's a known issue
- https://github.com/NixOS/nixpkgs/pull/242098
- https://github.com/NixOS/nixpkgs/pull/273170
- https://github.com/NixOS/nixpkgs/pull/323613
