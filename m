From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sgx-sdk: 2.21 -> 2.23
Date: Thu, 01 Feb 2024 04:13:01 +0000
Message-ID: <283405.c1920471673@nixpkgs.nixlore.dev>
In-Reply-To: <283405@nixpkgs.nixlore.dev>
References: <283405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283405#issuecomment-1920471673
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @phlip9 would you mind adding [CppMicroServices-no-mtime.patch](https://github.com/NixOS/nixpkgs/pull/243098/commits/cd45c60176cc0e110d559833ef139687d2f6c011#diff-a7013cc07882ec87c810f1f14bbb0064d4488f40a19a45e0317d8b729f8d7264) for reproducible builds??

Tested -- looks like it works great! Thanks <3

Added commit: <https://github.com/NixOS/nixpkgs/pull/283405/commits/5b382ad647a9e57d3d577fb7a3a7c60f24041c30>

> Seems like this runs also into https://github.com/NixOS/nixpkgs/pull/243098#issuecomment-1910248447

Yeah I'm having the same problem, works on real Intel HW but fails elsewhere. Will move `sgx-ssl` tests to a "intel HW only" passthru.

On a related note, I don't actually use this `sgx-ssl` package and I'm wondering how people are using this.
