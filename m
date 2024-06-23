From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydantic-core: fix cargoDeps hash
Date: Sun, 23 Jun 2024 14:45:53 +0000
Message-ID: <321960.c2185018505@nixpkgs.nixlore.dev>
In-Reply-To: <321960@nixpkgs.nixlore.dev>
References: <321960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321960#issuecomment-2185018505
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for having a look.
> 
> > Can't reproduce after picking the latest pydantic-core update on top of master. What platform are you on?
> 
> Problem shows up in staging, not master. x86_64-linux.

We ran python-updates on top of staging for the last five days and have not encounterd the hash mismatch either.
