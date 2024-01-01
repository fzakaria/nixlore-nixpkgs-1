From: "hummeltech" <hummeltech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mapnik: unstable-2022-10-18 -> unstable-2023-11-28
Date: Mon, 01 Jan 2024 19:56:53 +0000
Message-ID: <277128.c1873458269@nixpkgs.nixlore.dev>
In-Reply-To: <277128@nixpkgs.nixlore.dev>
References: <277128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277128#issuecomment-1873458269
X-GitHub-Login: hummeltech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright @dotlambda, I figured out the `python-mapnik` issue and I now have `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` running without errors on my machine. Let me know if it's working for you.

It looks like support for `Proj >= 6` isn't completely merged into the default branch, so I tried out the `proj6` branch (omitting the latest commits which break the build,) and everything builds again successfully.
https://github.com/mapnik/python-mapnik/compare/master...proj6

The patch from your previous comment is included in the aforementioned branch.
