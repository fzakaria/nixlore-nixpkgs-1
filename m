From: "raingloom" <raingloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ghidra: gdb does not work
Date: Sun, 25 May 2025 21:40:28 +0000
Message-ID: <408548.c2908099974@nixpkgs.nixlore.dev>
In-Reply-To: <408548@nixpkgs.nixlore.dev>
References: <408548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408548#issuecomment-2908099974
X-GitHub-Login: raingloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ...
> makes debugging work for me (the key part is the `PYTHONPATH` fix). I also have something similar to [programs.ghidra.gdb](https://search.nixos.org/options?channel=unstable&show=programs.ghidra.gdb&from=0&size=50&sort=relevance&type=packages&query=programs.ghidra) enabled, so gdb detects relevant python packages.
> ...

Oh, maybe that was the issue for me, I just added the `ghidra` packages to my packages instead of using the `packages.ghidra` options.
