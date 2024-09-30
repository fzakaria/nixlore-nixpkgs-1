From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvd: 0.2.3 -> 0.2.4, switch source repository to Sourcehut
Date: Mon, 30 Sep 2024 10:08:05 +0000
Message-ID: <345403.c2382689534@nixpkgs.nixlore.dev>
In-Reply-To: <345403@nixpkgs.nixlore.dev>
References: <345403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345403#issuecomment-2382689534
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if that specific rule is enforced or written somewhere in a file

Yes, specifically in contributing.md. [^1]

> - Create a commit for each logical unit.
> - [...]

Then we could use `git cherry-pick -x` to backport just the source update commit for https://github.com/NixOS/nixpkgs/pull/345406 [^2]

These are not entirely enforced and mandatory persay, but it's a good practice. 

[^1]: https://github.com/NixOS/nixpkgs/blob/b5308e754789375535fad708ea7ab644bbc1c84c/CONTRIBUTING.md#commit-conventions

[^2]: https://github.com/NixOS/nixpkgs/blob/b5308e754789375535fad708ea7ab644bbc1c84c/CONTRIBUTING.md#manually-backporting-changes
