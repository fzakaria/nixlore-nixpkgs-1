From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Sun, 01 Dec 2024 06:24:04 +0000
Message-ID: <350069.c2509594972@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2509594972
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AH that would do it.. I'm importing the PR in the same way. How did you turn it on for the PR version of nixpkgs?

[Here's my flake. Line 51 contains all the config for the wivrn overlay](https://github.com/Mistyttm/nixos-configs/blob/main/flake.nix)

> Also on another note.. I notice when I directly add the package files into my flake and add the package itself as an overlay, it tells me it's missing `CUDA_TOOLKIT_ROOT_DIR` for CMake 👀

That is the exact same error as me, that makes me so happy to know I'm not alone :sob:
