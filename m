From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia-bin: autoPatchelf manually to avoid mangling cache
Date: Sun, 08 Dec 2024 09:09:25 +0000
Message-ID: <362412.c2525550988@nixpkgs.nixlore.dev>
In-Reply-To: <362412@nixpkgs.nixlore.dev>
References: <362412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362412#issuecomment-2525550988
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it would give out wrong computations on failing platforms, which is detrimental if you rely on it to be correct.

But, I can run `julia_111-bin` from `master` just fine on this machine, because it gets fetched from cache.nixos.org and the tests don't get run. Does that mean I might get wrong calculations on this machine?
