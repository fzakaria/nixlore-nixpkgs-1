From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 4.4.6 -> 5.0.9
Date: Tue, 23 Jul 2024 22:15:40 +0000
Message-ID: <303930.r2195180597@nixpkgs.nixlore.dev>
In-Reply-To: <303930@nixpkgs.nixlore.dev>
References: <303930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303930#pullrequestreview-2195180597
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result of `nixpkgs-review pr 303930` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- xpraWithNvenc
- xpraWithNvenc.dist

  3 packages built:

- run-scaled
- xpra
- xpra.dist

`xpraWithNvenc` was already broken, so this looks good to me. A couple final nits; sorry for not catching these earlier!
