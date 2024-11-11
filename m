From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages: don't depend on setup hooks' bash eval (part with fewer rebuilds)
Date: Mon, 11 Nov 2024 08:05:59 +0000
Message-ID: <354811.c2467480243@nixpkgs.nixlore.dev>
In-Reply-To: <354811@nixpkgs.nixlore.dev>
References: <354811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354811#issuecomment-2467480243
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build turns out to be reproducible on the `master` branch with the `--rebuild` flag.
> 
> The `conan` changes here seem trivial. Maybe they trigger the failure just by causing a rebuild.

The build log of the `master` build with `--rebuilds` by `nixbuild.net` is similar to that after this change but different from that of OfBorg. Both fail the tests.
