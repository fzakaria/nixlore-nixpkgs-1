From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect linker flags passed to Rust riscv32imc-unknown-none-elf cross-compiler
Date: Thu, 20 Jun 2024 15:30:26 +0000
Message-ID: <281527.c2180987175@nixpkgs.nixlore.dev>
In-Reply-To: <281527@nixpkgs.nixlore.dev>
References: <281527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281527#issuecomment-2180987175
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: weirdness - Ah, I see, I think :)

Regarding the `rustc.config` change: I had just stumbled upon https://github.com/NixOS/nixpkgs/pull/319624 and supposedly "This is the new way (tm)", following https://github.com/NixOS/nixpkgs/pull/271707 .
