From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] How to use linter (`nixf`) to standardize the usage of `with`?
Date: Sun, 28 Jul 2024 03:52:42 +0000
Message-ID: <330563.c2254332531@nixpkgs.nixlore.dev>
In-Reply-To: <330563@nixpkgs.nixlore.dev>
References: <330563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330563#issuecomment-2254332531
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw this example yesterday and it's kinda reasonable:

https://github.com/NixOS/nixpkgs/blob/b73c2221a46c13557b1b3be9c2070cc42cf01eb3/pkgs/os-specific/linux/kernel/linux-rt-5.15.nix#L33-L41

But as long as lib.mkForce is used inside, it will be escaping with, so not agreed by nixf.
