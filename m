From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sourcehut.pastesrht: add missing backend component
Date: Wed, 15 Nov 2023 21:49:21 +0000
Message-ID: <267538.c1813314466@nixpkgs.nixlore.dev>
In-Reply-To: <267538@nixpkgs.nixlore.dev>
References: <267538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267538#issuecomment-1813314466
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, I'll smoke-test it in the next few days if needed.

Result of `nixpkgs-review pr 267538` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  2 packages built:

- sourcehut.pastesrht
- sourcehut.pastesrht.dist
