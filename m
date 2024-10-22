From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.wandb: 0.16.0 -> 0.18.5
Date: Tue, 22 Oct 2024 03:36:41 +0000
Message-ID: <350098.c2428141597@nixpkgs.nixlore.dev>
In-Reply-To: <350098@nixpkgs.nixlore.dev>
References: <350098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350098#issuecomment-2428141597
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the aarch64-darwin build fail for a different reason:
```
❯ nix-build -A python3Packages.wandb   
...
       error: Package ‘gpu-stats-0.2.0’ in /Users/samuelainsworth/dev/nixpkgs/pkgs/development/python-modules/wandb/default.nix:88 is marked as broken, refusing to evaluate.
...
```
@GaetanLepage is there something different about your setup?

FWIW I'm happy to merge without darwin support since building on linux is an improvement over the current status quo.
