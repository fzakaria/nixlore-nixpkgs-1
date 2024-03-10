From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkgmap{,-splitter}: make deterministic add missing phase hook calls
Date: Sun, 10 Mar 2024 12:23:39 +0000
Message-ID: <294708.c1987209278@nixpkgs.nixlore.dev>
In-Reply-To: <294708@nixpkgs.nixlore.dev>
References: <294708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294708#issuecomment-1987209278
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 294708` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
>
>   1 package failed to build:
>
>
- mkgmap
>
>
>
>   1 package built:
>
>
- mkgmap-splitter
>
>
>
> ```
>        > BUILD FAILED
>        > /private/tmp/nix-build-mkgmap-4918.drv-0/mkgmap-r4918/build.xml:302: Test failed.  See test-reports/index.html
> ```
Huh, that's weird... OfBorg seems to have been able to build it without a problem.
I don't have a darwin machine to build this on, so I'd appreciate it if you looked into where exactly it failed.
