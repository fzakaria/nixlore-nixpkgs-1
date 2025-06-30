From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: discourage overrideAttrs within Nixpkgs
Date: Mon, 30 Jun 2025 12:11:28 +0000
Message-ID: <421201.c3018917154@nixpkgs.nixlore.dev>
In-Reply-To: <421201@nixpkgs.nixlore.dev>
References: <421201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421201#issuecomment-3018917154
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that if we introduce versioned attributes in `python3Packages`, we'll see many more uses of them in `pkgs/development/python-modules` (where they may only be used at build time) or outside of that in `depencies` (where `packageOverrides` should be used instead).
It would be nice to come up with an idea that prevents that.
Maybe put them under `python3Packages.otherVersions`? But i guess that wouldn't play well with `packageOverrides`?
