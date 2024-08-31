From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages: don't propagate numpy_1 if also numpy_2 is supported
Date: Sat, 31 Aug 2024 22:29:01 +0000
Message-ID: <338334.c2323059681@nixpkgs.nixlore.dev>
In-Reply-To: <338334@nixpkgs.nixlore.dev>
References: <338334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338334#issuecomment-2323059681
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I want to contribute a package to Nixpkgs that requires both `scipy` along with `numpy_2`, and not `numpy_1` - for that package it wouldn't be suitable to use `packageOverrides` - as that will still cause collisions.

Is that because SciPy doesn't yet support NumPy 2?
