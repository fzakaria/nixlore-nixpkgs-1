From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Sun, 24 Nov 2024 03:41:45 +0000
Message-ID: <355847.c2495782853@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2495782853
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was experimenting on evaluating the package list as a package that takes `pkgs.path`.

That way the top level eval can be run as a normal build, getting remote builder support by extension.

Getting the difference between two nixpkgs commits is as easy as building this package in both revisions then running diff in the results.

https://github.com/NixOS/nixpkgs/pull/357934
