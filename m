From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy2Packages.python-engineio-v3: fix the eval
Date: Sat, 31 Aug 2024 13:58:16 +0000
Message-ID: <338596.c2322905279@nixpkgs.nixlore.dev>
In-Reply-To: <338596@nixpkgs.nixlore.dev>
References: <338596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338596#issuecomment-2322905279
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't make Python 2-specific changes inside `pkgs/development/python-modules`.
