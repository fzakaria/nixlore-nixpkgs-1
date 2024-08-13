From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.wsme: drop nose dependency
Date: Tue, 13 Aug 2024 23:50:22 +0000
Message-ID: <334472.c2287409049@nixpkgs.nixlore.dev>
In-Reply-To: <334472@nixpkgs.nixlore.dev>
References: <334472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334472#issuecomment-2287409049
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has no maintainer, isn’t used by anything in tree, has been disabled on Python ≥ 3.9 for years, and has been kept alive by mass bumps and Zero Hydra Failures for years…

Upstream doesn’t seem to be totally dead but I’m wondering if it’s worth continuing to devote more collective effort to this package that I get the impression nobody is using. It doesn’t have [many reverse dependencies on PyPI](https://www.wheelodex.org/projects/wsme/rdepends/).

Are you interested in adopting this package? If so, we ought to do a bit more clean‐up (e.g. it doesn’t depend on `six` any more at a glance, and there might be other outdated dependencies). Otherwise, maybe we should just drop this and if anyone else wants to use it they can easily bring it back and take up maintenance.
