From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `kdePackages.kio` retains references to `-dev` packages
Date: Sun, 21 Apr 2024 16:21:07 +0000
Message-ID: <305632.c2068124048@nixpkgs.nixlore.dev>
In-Reply-To: <305632@nixpkgs.nixlore.dev>
References: <305632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305632#issuecomment-2068124048
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That change brings the `kio` closure from (nominally) 1.05 GiB to 925 MiB.
I think the other notably sized dependency would be `ki18n-6.1.0-dev` which appears to add 100+ MiB of its own (as it brings along `python3`), but it's indirectly coming from `kdoctools`
