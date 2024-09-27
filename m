From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: this derivation has bad 'meta.outputsToInstall
Date: Fri, 27 Sep 2024 20:52:58 +0000
Message-ID: <344632.c2380045463@nixpkgs.nixlore.dev>
In-Reply-To: <344632@nixpkgs.nixlore.dev>
References: <344632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344632#issuecomment-2380045463
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a weird error which sometimes happens with no known definite cause

Maybe `-vvvvvvvv` with `nix-env` would show something useful.

You may be able to find a fix

https://discourse.nixos.org/t/error-this-derivation-has-bad-meta-outputstoinstall/20019
https://github.com/NixOS/nixpkgs/issues/189555
https://github.com/NixOS/nix/issues/9340
