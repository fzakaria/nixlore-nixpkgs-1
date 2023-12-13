From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer-list: make `github`, `githubId` mandatory fields
Date: Wed, 13 Dec 2023 10:43:11 +0000
Message-ID: <273220.c1853674419@nixpkgs.nixlore.dev>
In-Reply-To: <273220@nixpkgs.nixlore.dev>
References: <273220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273220#issuecomment-1853674419
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I do stuff concerning a package and see `foo` in `meta.maintainers`, I evaluate `lib.maintainers.foo.github`

For many years, this was not supposed to work (although it might happen). So if there are reasons for this to work, you should probably open a feature request.

Anyway, if pinging maintainers that use e-mail seems to be a problem, this is a script that do a basic ping that could be processed by a MTA with pipelining support:

https://codeberg.org/gm6k/nix-maintainer-tooling/src/branch/main/mail-maintainers.nix
