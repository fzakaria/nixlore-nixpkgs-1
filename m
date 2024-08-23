From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcalcli: enable tests
Date: Fri, 23 Aug 2024 23:45:04 +0000
Message-ID: <336883.c2307931478@nixpkgs.nixlore.dev>
In-Reply-To: <336883@nixpkgs.nixlore.dev>
References: <336883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336883#issuecomment-2307931478
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Your `$PYTHONPATH` shouldn't be set.
> 
> ```
> $ echo ${PYTHONPATH:?It’s not set.}
> bash: PYTHONPATH: It’s not set.
> ```

But `nix-shell` sets `$PYTHONPATH`.
