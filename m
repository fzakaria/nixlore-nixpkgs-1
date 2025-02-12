From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.27.0 -> 1.27.1
Date: Wed, 12 Feb 2025 15:58:27 +0000
Message-ID: <381469.r2612430256@nixpkgs.nixlore.dev>
In-Reply-To: <381469@nixpkgs.nixlore.dev>
References: <381469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381469#pullrequestreview-2612430256
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
basedpyright> Running phase: installCheckPhase
basedpyright> Executing versionCheckPhase
basedpyright> Successfully managed to find version 1.27.1 in the output of the command /nix/store/0m57b8f0ldv9q2xp1wgj5lffkbrcaqww-basedpyright-1.27.1/bin/basedpyright --version
basedpyright> basedpyright 1.27.1
basedpyright> based on pyright 1.1.394
basedpyright> Finished versionCheckPhase
basedpyright> no Makefile or custom installCheckPhase, doing nothing
equal-contents-simple-type-checking> Checking:
equal-contents-simple-type-checking> simple type checking
equal-contents-simple-type-checking> expected /nix/store/4xppa4xr5b5cqddddmyghg1kc38jicig-expected and actual /nix/store/xqzmlzsi5nb5x2drj7d67ig9ix0ybqqz-actual match.
equal-contents-simple-type-checking> OK
```

Package builds and tests pass on my machine too, so all good! Thanks!

Reviewed-by: kiike <kiike@users.noreply.github.com>
