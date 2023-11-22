From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.pycairo: backport test fix
Date: Wed, 22 Nov 2023 21:43:40 +0000
Message-ID: <269158.c1823546792@nixpkgs.nixlore.dev>
In-Reply-To: <269158@nixpkgs.nixlore.dev>
References: <269158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269158#issuecomment-1823546792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As long as python2 itself remains in nixpkgs, I think it would be valuable to upstream _small_ fixes to keep these cool apps working. Otherwise, they might just die, like tears in rain...

It is not being checked by hydra or ofborg and regressions are always noticed really, really late. We should really not rely on it in anyway and it should be considered almost removed at this point.
