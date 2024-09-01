From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages: don't propagate numpy_1 if also numpy_2 is supported
Date: Sun, 01 Sep 2024 14:15:56 +0000
Message-ID: <338334.c2323359208@nixpkgs.nixlore.dev>
In-Reply-To: <338334@nixpkgs.nixlore.dev>
References: <338334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338334#issuecomment-2323359208
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm against moving numpy to buildInputs because I think that the lack of propagation of numpy greatly impacts downstream packages.
Also, having a separate package tree for numpy2 seems to put an undue burden on all python maintainers.
I like dotlambda's suggestion, `passthru.tests`.
