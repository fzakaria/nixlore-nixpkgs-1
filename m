From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Sat, 25 Nov 2023 06:39:58 +0000
Message-ID: <269551.c1826231847@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1826231847
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mic92 As the maintainer of `nix-ld`, any comments on adding `libDir` to the platform attrset, how this interacts with `nix-ld`, or how this is implemented, generally? Should I change the `nix-ld` ~~module~~(EDIT: package) to use `libDir` in this PR as well?
