From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pythonImportsCheckHook: doesn't work with .pth files
Date: Fri, 19 Apr 2024 13:02:38 +0000
Message-ID: <289340.c2066532400@nixpkgs.nixlore.dev>
In-Reply-To: <289340@nixpkgs.nixlore.dev>
References: <289340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289340#issuecomment-2066532400
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [sitecustomize.py](https://docs.python.org/3/library/site.html#module-sitecustomize) is a normal python module, so the first one found on PYTHONPATH should "win" while all others are ignored.

IIRC our `withPackages` merges inputs into a single site-packages and tests for conflicts
