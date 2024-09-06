From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dwl` fails to build in custom flake
Date: Fri, 06 Sep 2024 17:37:08 +0000
Message-ID: <339520.c2334526074@nixpkgs.nixlore.dev>
In-Reply-To: <339520@nixpkgs.nixlore.dev>
References: <339520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339520#issuecomment-2334526074
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just an update: I tried the below command to use `dwl` 0.7 from Nixpkgs unstable.

```shell
$ nix run -L github:nixos/nixpkgs/nixos-unstable#dwl
ac: Unknown GPU, using 0 for raster_config
Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)
zsh: segmentation fault (core dumped)  nix run -L github:nixos/nixpkgs/nixos-unstable#dwl
```

I still think it's specific to my system, but I wanted to get some input from anyone using a 780M AMD iGPU, to compare notes.

I will not be re-opening this issue at this moment.
