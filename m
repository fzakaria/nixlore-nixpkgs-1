From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invidious: 0.20.1-unstable-2024-02-18 -> 0.20.1-unstable-2024-03-08
Date: Wed, 27 Mar 2024 14:11:27 +0000
Message-ID: <296371.c2022873501@nixpkgs.nixlore.dev>
In-Reply-To: <296371@nixpkgs.nixlore.dev>
References: <296371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296371#issuecomment-2022873501
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm tests still fail with this. No idea why cross-compilation seems to be involved here, especially for something like `builder.pl`.

```
error: a 'x86_64-linux' with features {} is required to build '/nix/store/jb9c39a65i2s6paj6inwjx7crjywgky9-builder.pl.drv', but I am a 'aarch64-darwin' with features {benchmark, big-parallel, nixos-test}
```
