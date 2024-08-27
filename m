From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] Heroic Games Launcher: 2.14.1 -> 2.15.1
Date: Tue, 27 Aug 2024 03:30:11 +0000
Message-ID: <337312.c2311498678@nixpkgs.nixlore.dev>
In-Reply-To: <337312@nixpkgs.nixlore.dev>
References: <337312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337312#issuecomment-2311498678
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we have to use `pnpm` here? I guess it’s an upstream change?

Yes, it was an upstream change.

> FWIW this builds fine, but I’d like someone else to check it before merging.

I just checked out the branch for this PR and tried building `heroic`, and it looks like `comet-gog` is missing.
```console
error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "comet-gog" at /home/aidan/src/nixpkgs/pkgs/games/heroic/default.nix:12'
```
I'm not sure why this didn't cause `ofborg-eval` to fail.
