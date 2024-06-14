From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.tests.nix-pythonprefix-mypy: Avoid unnecessary rebuilds
Date: Fri, 14 Jun 2024 20:12:45 +0000
Message-ID: <319888.c2168696161@nixpkgs.nixlore.dev>
In-Reply-To: <319888@nixpkgs.nixlore.dev>
References: <319888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319888#issuecomment-2168696161
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mentioned the attribute that builds this in the description :P

The derivation mentioned definitely causes this package to be built, but it _doesn't_ directly show it, so my workflow of `nix derivation show` to find the inputSrc and diff it vs. what's on master right now didn't work.
