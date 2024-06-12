From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/amdvlk: init module
Date: Wed, 12 Jun 2024 20:38:38 +0000
Message-ID: <318175.c2163858106@nixpkgs.nixlore.dev>
In-Reply-To: <318175@nixpkgs.nixlore.dev>
References: <318175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318175#issuecomment-2163858106
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found it in the [nixpkgs flake](https://github.com/NixOS/nixpkgs/blob/c870e19d09a9f539fd322039843d1cf705c65f3c/flake.nix#L74) and i combine it with the `refs/pull/<id>/merge` ref, which is like `refs/pull/<id>/head` but merged on top of master
```
nix build github:nixos/nixpkgs/refs/pull/318175/merge#htmlDocs.nixosManual.x86_64-linux
```
