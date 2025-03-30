From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pulumi: 3.156.0 -> 3.162.0
Date: Sun, 30 Mar 2025 13:26:17 +0000
Message-ID: <393740.c2764563499@nixpkgs.nixlore.dev>
In-Reply-To: <393740@nixpkgs.nixlore.dev>
References: <393740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393740#issuecomment-2764563499
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not immediately clear to me, why we need such a big update script - and there is no explanation anywhere.

Have you looked into [`experimental-update-script-combinators`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/common-updater/combinators.nix)? Maybe they could allow a much simpler implementation?
