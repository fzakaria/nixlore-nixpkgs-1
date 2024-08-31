From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy27Packages.incremental: fix the eval
Date: Sat, 31 Aug 2024 22:54:10 +0000
Message-ID: <338559.c2323064175@nixpkgs.nixlore.dev>
In-Reply-To: <338559@nixpkgs.nixlore.dev>
References: <338559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338559#issuecomment-2323064175
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can fix `buildPythonPackage` instead.

You'd have to replicate https://github.com/NixOS/nixpkgs/commit/b9138b7c072f5 in `pkgs/development/interpreters/python/python2/mk-python-derivation.nix`.
