From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy27Packages.incremental: fix the eval
Date: Sat, 31 Aug 2024 14:01:23 +0000
Message-ID: <338559.c2322906137@nixpkgs.nixlore.dev>
In-Reply-To: <338559@nixpkgs.nixlore.dev>
References: <338559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338559#issuecomment-2322906137
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't make Python 2-specific changes inside `pkgs/development/python-modules`. You can fix `buildPythonPackage` instead.
