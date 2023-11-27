From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.amazon-ion: 0.10.0 -> 0.11.2
Date: Mon, 27 Nov 2023 18:57:32 +0000
Message-ID: <270380.r1751153711@nixpkgs.nixlore.dev>
In-Reply-To: <270380@nixpkgs.nixlore.dev>
References: <270380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270380#pullrequestreview-1751153711
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 270380` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and already failed to build on hydra master:

- python310Packages.ionhash: plain log <https://termbin.com/8xcn>
- python310Packages.pyqldb: log was empty
- python311Packages.ionhash: plain log <https://termbin.com/2p8b>
- python311Packages.pyqldb: log was empty

4 packages built:

- python310Packages.amazon-ion
- python310Packages.amazon-ion.dist
- python311Packages.amazon-ion
- python311Packages.amazon-ion.dist
