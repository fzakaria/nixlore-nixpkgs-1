From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubecolor: add shell completion support
Date: Wed, 18 Sep 2024 18:43:37 +0000
Message-ID: <342805.c2359170357@nixpkgs.nixlore.dev>
In-Reply-To: <342805@nixpkgs.nixlore.dev>
References: <342805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342805#issuecomment-2359170357
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://kubecolor.github.io/setup/shells/bash/, I don't think `kubecolor` provides its own completions, it re-uses the completions for kubectl.

I don't know if it makes sense to explicitly generate them here from the `kubectl` package.

Please also read https://nixos.org/manual/nixpkgs/unstable/#installshellfiles-installshellcompletion-exampleusage-guarded to guard the program executions for cross-compilation.
