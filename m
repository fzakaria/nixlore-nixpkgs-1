From: "timKraeuter" <timKraeuter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maude: 3.3.1 -> 3.4
Date: Sun, 04 Aug 2024 19:31:44 +0000
Message-ID: <331988.c2267645157@nixpkgs.nixlore.dev>
In-Reply-To: <331988@nixpkgs.nixlore.dev>
References: <331988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331988#issuecomment-2267645157
X-GitHub-Login: timKraeuter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 331988` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 1 package failed to build:
> 1 package built:
> 
> Seems to be caused by https://github.com/tamarin-prover/tamarin-prover/blob/7b79a738b75c6fc8825614c23e3dc43381d3a203/src/Main/Console.hs#L176

Thanks for the information. I created a [pull request to update Maude](https://github.com/tamarin-prover/tamarin-prover/pull/670) in the tamarin-prover.
