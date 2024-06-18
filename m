From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glances: update to unstable 4.0.8 to fix tests on aarch64
Date: Tue, 18 Jun 2024 09:00:47 +0000
Message-ID: <318070.c2175578632@nixpkgs.nixlore.dev>
In-Reply-To: <318070@nixpkgs.nixlore.dev>
References: <318070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318070#issuecomment-2175578632
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since this seems to be fixed upstream now, how difficult would it be to cherry-pick the relevant commits instead?

It seemed this was more work than anticipated. It is not enough to just pull in the upstream patch (see revised PR description), but should work  now without issues on all tested systems.
