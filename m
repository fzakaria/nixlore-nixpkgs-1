From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maude: 3.3.1 -> 3.4
Date: Sun, 04 Aug 2024 16:05:42 +0000
Message-ID: <331988.c2267591495@nixpkgs.nixlore.dev>
In-Reply-To: <331988@nixpkgs.nixlore.dev>
References: <331988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331988#issuecomment-2267591495
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Result of `nixpkgs-review pr 331988` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- tamarin-prover

  1 package built:

- maude

Seems to be caused by https://github.com/tamarin-prover/tamarin-prover/blob/7b79a738b75c6fc8825614c23e3dc43381d3a203/src/Main/Console.hs#L176
