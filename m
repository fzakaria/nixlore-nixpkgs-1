From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker has deprectated the `devicemapper` storage driver, service fails to start now on zfs systems
Date: Mon, 20 Nov 2023 14:19:39 +0000
Message-ID: <268552.c1819154780@nixpkgs.nixlore.dev>
In-Reply-To: <268552@nixpkgs.nixlore.dev>
References: <268552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268552#issuecomment-1819154780
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the mass pings on your recent PRs, @con-f-use, it seems like you are using git incorrectly: checking out your PR https://github.com/NixOS/nixpkgs/pull/268681 and running `git log`, I see *exactly one* commit with an enormous diff, which seems to indicate that you've somehow squashed *the entire history* of nixpkgs into a single commit. You can see this with `git show` before pushing.

What `git` commands are you running?
