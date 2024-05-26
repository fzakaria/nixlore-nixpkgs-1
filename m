From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sarif-fmt: init at 0.4.2
Date: Sun, 26 May 2024 01:43:31 +0000
Message-ID: <266570.c2131919025@nixpkgs.nixlore.dev>
In-Reply-To: <266570@nixpkgs.nixlore.dev>
References: <266570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266570#issuecomment-2131919025
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin build fails `error[E0463]: can't find crate for `profiler_builtins` 

https://github.com/NixOS/nixpkgs/blob/c40ee67f05e978a7eaf9c7e24fbca4fdac26f90c/pkgs/development/compilers/rust/rustc.nix#L143

asked in the nix rust matrix room about enabling profiling on darwin
