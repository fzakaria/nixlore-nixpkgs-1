From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] composefs: 1.0.2 -> 1.0.3
Date: Sun, 25 Feb 2024 17:53:35 +0000
Message-ID: <284793.c1963012906@nixpkgs.nixlore.dev>
In-Reply-To: <284793@nixpkgs.nixlore.dev>
References: <284793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284793#issuecomment-1963012906
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Looks like systemd is not very happy with these tests on aarch64.
> 
> What do we do about it? I don't want to mark the package broken.

The tests were added to verify updating this package doesn't break perlless activation and don't actually indicate problems with this package by itself, but it looks like that test never succeeded on aarch64 even before this update.

I'd like to keep the tests imported so at least the `x86_64` implementation can be tested, but I'm not sure what to do about the `aarch64` test for perlless activation.
