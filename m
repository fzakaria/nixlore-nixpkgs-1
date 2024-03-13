From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.32.2 -> 0.33.0
Date: Wed, 13 Mar 2024 16:07:57 +0000
Message-ID: <295539.c1994813048@nixpkgs.nixlore.dev>
In-Reply-To: <295539@nixpkgs.nixlore.dev>
References: <295539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295539#issuecomment-1994813048
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> see the ofborg output in the checks.

`error: a 'aarch64-linux' with features {} is required to build '/nix/store/70vb73asfydfxff8c7ksw2ny1d4gpfvj-Xresources-Xft.drv', but I am a 'aarch64-darwin' with features {benchmark, big-parallel, nixos-test}`

Looks more like an ofborg issue to me (zero experience with it to be honest).
