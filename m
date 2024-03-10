From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] i3: fix and reenable the testsuite
Date: Sun, 10 Mar 2024 21:08:49 +0000
Message-ID: <294809.c1987363245@nixpkgs.nixlore.dev>
In-Reply-To: <294809@nixpkgs.nixlore.dev>
References: <294809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294809#issuecomment-1987363245
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stigtsp As advised in #294728, I created a PR to enable tests in the `i3` package; however, I also needed to disable tests in the [`i3-rounded`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/window-managers/i3/rounded.nix) package, which uses `i3.overrideAttrs` to build some old fork of `i3` — apparently the testsuite in that fork is not properly maintained, and some tests are failing.
