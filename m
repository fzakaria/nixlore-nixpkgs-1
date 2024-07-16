From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] gnucash: 5.6 -> 5.8
Date: Tue, 16 Jul 2024 06:41:03 +0000
Message-ID: <327459.c2230137315@nixpkgs.nixlore.dev>
In-Reply-To: <327459@nixpkgs.nixlore.dev>
References: <327459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327459#issuecomment-2230137315
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This does not appear to meet the backport criteria.

Huh, I thought these kinds of changes were allowed. Could you clarify?
I think this change does meet the backport criteria:

> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations. Here are some examples of backwards-compatible changes that are okay to backport:
> [...]
> - Package version updates
> [...]
>   - Minor versions with new functionality, but no breaking changes

I could be wrong, but I do not think this version bump brings backwards-incompatible changes.
