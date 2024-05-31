From: "dairyisscary" <dairyisscary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushell: 0.93.0 -> 0.94.0
Date: Fri, 31 May 2024 15:38:03 +0000
Message-ID: <315618.c2142519307@nixpkgs.nixlore.dev>
In-Reply-To: <315618@nixpkgs.nixlore.dev>
References: <315618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315618#issuecomment-2142519307
X-GitHub-Login: dairyisscary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nice cleanup!

i also noticed this package is not doing a check phase (changed a few months back in fe856f46a11df0ef160d890fcc94e3e0eded7e50 because of some broken tests).

```nix
, doCheck ? false
```
can that be changed back to `true` with this release?

I also think its pretty normal to need to upgrade the various `nushellPlugins.*` packages due to breaking changes in nushell releases.
