From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name: recommendations for multi-versioned packages
Date: Thu, 29 Feb 2024 03:59:42 +0000
Message-ID: <292214.c1970353858@nixpkgs.nixlore.dev>
In-Reply-To: <292214@nixpkgs.nixlore.dev>
References: <292214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292214#issuecomment-1970353858
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are a lot of options in here, but it's not clear to me on first read which I'd want.

I do think the first one is the best general recommendation, maybe that should be highlighted more. The others are really just further refactorings that could optionally be done, which at that point don't actually have much to do with `pkgs/by-name` anymore. I don't think any of those refactorings is strictly superior either.

> Is there no way to loosen the checks somehow for packages that have yet to migrate?

I'm fairly undecided about this, but that is indeed a possibility. It will even be fairly easy once the automated migration is implemented (in code), because that needs to check the very same property: It can only migrate packages that don't share any files with other packages.
