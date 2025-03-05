From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] megasync: 5.6.1.0 -> 5.7.1.0
Date: Wed, 05 Mar 2025 01:52:36 +0000
Message-ID: <377302.c2699531369@nixpkgs.nixlore.dev>
In-Reply-To: <377302@nixpkgs.nixlore.dev>
References: <377302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377302#issuecomment-2699531369
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Section 2 of the [license](https://github.com/meganz/MEGAsync/blob/master/LICENCE.md) allows "non-commercial distribution." 
Section 1 says:
> “non-commercial distribution” means distribution of the code or any compilation of the code, or of any other application or program containing the code or any compilation of the code, where such distribution is not intended for or directed towards commercial advantage or monetary compensation.

Is it possible that the license could be switched to `unfreeRedistributable`? I'm not sure if this is also strong enough to allow distribution from the official binary cache, is there anyone who could confidently make this decision?
