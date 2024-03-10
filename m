From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkgmap{,-splitter}: make deterministic add missing phase hook calls
Date: Sun, 10 Mar 2024 15:00:34 +0000
Message-ID: <294708.c1987261452@nixpkgs.nixlore.dev>
In-Reply-To: <294708@nixpkgs.nixlore.dev>
References: <294708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294708#issuecomment-1987261452
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > OfBorg seems to have been able to build it without a problem.
> 
> That's indeed strange. Looks like build is impure.

By the way, was this regression introduced in this PR or was it here before?
If you change the original derivation a little bit so that it needs to be rebuilt locally, does it work?

A possible solution might be setting `-Dfile.encoding=UTF8"`
