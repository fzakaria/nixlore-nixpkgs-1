From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diffusers: init at 0.21.4
Date: Thu, 16 Nov 2023 04:05:07 +0000
Message-ID: <262469.c1813757177@nixpkgs.nixlore.dev>
In-Reply-To: <262469@nixpkgs.nixlore.dev>
References: <262469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262469#issuecomment-1813757177
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess these PRs make the test much faster.
https://github.com/huggingface/diffusers/pull/5533
https://github.com/huggingface/diffusers/pull/5535

> might be decent idea to merge in without tests as it's very active library

For example, I maintain a [langchain](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/langchain/default.nix) that is even faster to develop, but I enable tests and fix them when they start to fail.

> it works well

It may just look like it works.
For example, with [accelerate](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/accelerate/default.nix), which is developed by huggingface, enabling tests allowed us to find [bugs](https://github.com/huggingface/accelerate/issues/1787) and submit fixes to the upstream. It is necessary to actually run the tests to find nixpkgs-specific bugs that are not expected by the upstream.



> they are adding new tests every weak.

Since they add new features, they also add tests.
