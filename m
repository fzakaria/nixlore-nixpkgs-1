From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] woodpecker-{agent,cli,server}: 2.8.3 -> 3.0.1, invert deprecation wrapper for woodpecker-cli
Date: Tue, 21 Jan 2025 18:28:30 +0000
Message-ID: <375606.c2605458714@nixpkgs.nixlore.dev>
In-Reply-To: <375606@nixpkgs.nixlore.dev>
References: <375606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375606#issuecomment-2605458714
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We're going back to a previous name for the cli? Is upstream just indecisive?

Feels indecisive and different maintainers where involved in https://github.com/woodpecker-ci/woodpecker/issues/2112 and https://github.com/woodpecker-ci/woodpecker/pull/4673.

I would have linked to those PRs in my commit message, but I dislike how GitHub handles referencing issues and PRs from commits.

FWIW the docs now exclusively use `woodpecker-cli`, so for now this should be the way to go /shrug.
