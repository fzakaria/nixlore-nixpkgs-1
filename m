From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: pkgs.nixos
Date: Tue, 05 Dec 2023 22:59:21 +0000
Message-ID: <270294.c1841764361@nixpkgs.nixlore.dev>
In-Reply-To: <270294@nixpkgs.nixlore.dev>
References: <270294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270294#issuecomment-1841764361
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm wrong and everyone hates it, we could allow it later, perhaps with a flag.
The NixOS test framework also has an opt out, in case you set `node.pkgs` for all your tests, but some tests need their own custom `pkgs` through the `nixpkgs.*` options.
