From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Sun, 27 Oct 2024 18:46:04 +0000
Message-ID: <347222.c2440133636@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2440133636
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, can you help me on how to do a build of a package already in store? I tried `nix-build --check -A firefox` but that did not do the trick.

If you have a look at [all-packages.nix](https://github.com/NixOS/nixpkgs/blob/cc32dcbefbb9bc393fc0986aaa3dc0e3f59e8eb5/pkgs/top-level/all-packages.nix#L29248) you should be able to run `nix-build -A firefox` if you need more info please check the info on `nix-build` comamand [here](https://nix.dev/manual/nix/2.24/command-ref/nix-build.html?highlight=nix-build)
