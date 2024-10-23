From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruff missing python library
Date: Wed, 23 Oct 2024 06:23:59 +0000
Message-ID: <350608.c2431019867@nixpkgs.nixlore.dev>
In-Reply-To: <350608@nixpkgs.nixlore.dev>
References: <350608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350608#issuecomment-2431019867
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's enough for me to be against that change. Consider example I run ruff in CI to lint python code, I don't need python or anything else just ruff binary and I want to build nix env as fast as possible. Pulling python env in this example is just a waste of resourcers.

I agree and feel quite uncomfortable with unnecessarily entangle the `ruff` package with the python package set.
Maybe a new derivation could be written that re-uses the `src` from `pkgs.ruff`.
