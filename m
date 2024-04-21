From: "npatsakula" <npatsakula@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: 2.0.0 -> 2.2.2
Date: Sun, 21 Apr 2024 16:38:58 +0000
Message-ID: <302427.c2068129241@nixpkgs.nixlore.dev>
In-Reply-To: <302427@nixpkgs.nixlore.dev>
References: <302427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302427#issuecomment-2068129241
X-GitHub-Login: npatsakula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> aarch64-darwin is still failing, did you forget to push the change?

Hello @pbsds! My bad, looks like I need your help:

1. I don't understand this [error message](https://github.com/NixOS/nixpkgs/pull/302427/checks?check_run_id=24033577077) and I am unable to associate it to particular package test.
2. I can't reproduce this test on my `aarch64-darwin` machine, It compiles without errors (I'm using this package from flake).
