From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy2Packages.python-socketio-v4: fix the eval
Date: Sat, 31 Aug 2024 13:59:44 +0000
Message-ID: <338597.c2322905574@nixpkgs.nixlore.dev>
In-Reply-To: <338597@nixpkgs.nixlore.dev>
References: <338597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338597#issuecomment-2322905574
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't make Python 2-specific changes inside `pkgs/development/python-modules`.
