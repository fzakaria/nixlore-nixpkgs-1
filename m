From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages: don't propagate numpy_1 if also numpy_2 is supported
Date: Sun, 01 Sep 2024 06:10:02 +0000
Message-ID: <338334.c2323185419@nixpkgs.nixlore.dev>
In-Reply-To: <338334@nixpkgs.nixlore.dev>
References: <338334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338334#issuecomment-2323185419
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No. I suggest you add a top-level package (outside of `python3Packages`) that uses `packageOverrides` to set `numpy = self.numpy_2`. It would probably be the package you mention here:

OK I understand you now, but the package I was talking about is a Python package I want to add to `python-packages.nix` - that's why I said it wouldn't be suitable to use `packageOverrides`.
