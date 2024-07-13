From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: 25.3.2.12 -> 25.3.2.13; erlang_27: 27.0 -> 27.0.1
Date: Sat, 13 Jul 2024 19:03:03 +0000
Message-ID: <326403.c2227047895@nixpkgs.nixlore.dev>
In-Reply-To: <326403@nixpkgs.nixlore.dev>
References: <326403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326403#issuecomment-2227047895
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR broke erlang 27. Why was it merged without any checks actually passing? x86_64-linux ran, but it failed. @chiroptical indicated that they built this on aarch64-darwin, but erlang_27 fails there too.

```
/nix/store/m101dg80ngyjdb02g6jwy80sr7kzj26g-bash-5.2p26/bin/bash: line 1: /nix/store/2wgna59d979j3r3hwx0vjv4mi06dw1d0-ex_doc-0.34.1/bin/.ex_doc-wrapped: cannot execute: required file not found
```
