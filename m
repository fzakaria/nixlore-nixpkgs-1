From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pytensor: 2.18.2 -> 2.18.4, python311Packages.pymc: 5.10.1 -> 5.10.2
Date: Sat, 16 Dec 2023 01:45:20 +0000
Message-ID: <273654.c1858671831@nixpkgs.nixlore.dev>
In-Reply-To: <273654@nixpkgs.nixlore.dev>
References: <273654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273654#issuecomment-1858671831
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff looks fine to me, and I was able to test `pytensor` by dropping `jaxlib` and `jax` from the check inputs, but no such luck with `pymc` - there is simply too much breakage at the moment. Not sure what the protocol is here.
