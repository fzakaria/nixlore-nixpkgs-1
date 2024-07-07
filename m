From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: cleanup; move packages to `pkgs/by-name`; format via `nixfmt-rfc-style`
Date: Sun, 07 Jul 2024 16:28:07 +0000
Message-ID: <325128.c2212501049@nixpkgs.nixlore.dev>
In-Reply-To: <325128@nixpkgs.nixlore.dev>
References: <325128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325128#issuecomment-2212501049
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the right context see

See https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$PilZWDCiopphZRNWhHWCQ20bulZOY0ynW6nK5tPLElg?via=lossy.network&via=matrix.org&via=nixos.dev

and

https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$MACs3PednHwhc7EIDHG4DYWV9OW0hl2yBPcEApH8CzQ?via=lossy.network&via=matrix.org&via=nixos.dev

I believe the "stepping on toes" part comes from https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$c64jRjBheEYGyhl1XXNsZ-wUGfaahFwRkK3MsIXXG-o?via=lossy.network&via=matrix.org&via=nixos.dev

The main points are:
* Moving packages as part of a "general cleanup" treewide is not encouraged
* There has been significant historical turmoil around automatic formatting. And we are not at the point where automatic formatting is being done on the whole tree. We should wait for that.
* Even still, doing these things might be okay, but I believe that doing so should be up to the owners/maintainers of these packages. Not as part of a individual persons' desire to "clean up" derivations around the repository.

This PR's main motivation seems to be the by-name/formatting. And thus I think these things should not be encouraged _yet_. Especially not done unilaterally without the real maintainer's involvement.

This contributor is new and the advice was more general than necessarily for only this package
