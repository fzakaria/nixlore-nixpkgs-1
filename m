From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple `python2Packages` fail the evaluation due to `dependencies` in the environment.
Date: Fri, 06 Sep 2024 21:30:39 +0000
Message-ID: <340183.c2334837201@nixpkgs.nixlore.dev>
In-Reply-To: <340183@nixpkgs.nixlore.dev>
References: <340183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340183#issuecomment-2334837201
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting the solution from https://github.com/NixOS/nixpkgs/pull/338559#issuecomment-2323064175:

> > You can fix `buildPythonPackage` instead.
> 
> You'd have to replicate [b9138b7c072f5](https://github.com/NixOS/nixpkgs/commit/b9138b7c072f5) in `pkgs/development/interpreters/python/python2/mk-python-derivation.nix`.

Oops, didn't see that this was included in the OP.
