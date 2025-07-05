From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: Multiple python versions collision
Date: Sat, 05 Jul 2025 23:02:13 +0000
Message-ID: <369997.c3040384663@nixpkgs.nixlore.dev>
In-Reply-To: <369997@nixpkgs.nixlore.dev>
References: <369997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369997#issuecomment-3040384663
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not about what's "idiomatic for nix", it's just how shells work? You can't have the same binaries with the same name in the same shell without collision/masking.

And you were already given a workaround if you know which one should take precedence.

What's not idiomatic is putting this stuff in home-manager config, and you should not expect that to work even with just one interpreter. But the same collision problem with multiple interpreters occurs irrespective of whether you're in HM or in a devshell. i.e. there's not actually a problem to solve here in nixpkgs.
