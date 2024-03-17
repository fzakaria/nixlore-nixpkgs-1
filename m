From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Sun, 17 Mar 2024 04:01:42 +0000
Message-ID: <275701.c2002298416@nixpkgs.nixlore.dev>
In-Reply-To: <275701@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#issuecomment-2002298416
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In [devenv-nixpkgs](https://github.com/cachix/devenv-nixpkgs) I'm now using both patches and [basic tests pass](https://github.com/cachix/devenv/blob/rust-rewrite/tests/python-native-libs/devenv.nix).

I'm happy to extend the use cases there or port them to nixpkgs, but I'm not sure we can download stuff with pip here?
