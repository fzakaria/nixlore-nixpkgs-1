From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple `python2Packages` fail the evaluation due to `dependencies` in the environment.
Date: Thu, 03 Oct 2024 20:02:40 +0000
Message-ID: <340183.c2392229680@nixpkgs.nixlore.dev>
In-Reply-To: <340183@nixpkgs.nixlore.dev>
References: <340183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340183#issuecomment-2392229680
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few more fresh eval regressions with the same cause:
- `$ nix-instantiate -A pypy27Packages`
- `$ nix-instantiate -A pypy27Packages.pytest_7`
