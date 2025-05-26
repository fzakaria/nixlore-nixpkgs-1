From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] shaderc: 2024.0 -> 2025.2, koboldcpp: 1.86.2 -> 1.92
Date: Mon, 26 May 2025 14:01:55 +0000
Message-ID: <401421.c2909860996@nixpkgs.nixlore.dev>
In-Reply-To: <401421@nixpkgs.nixlore.dev>
References: <401421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401421#issuecomment-2909860996
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`x86_64-linux` checks passed, and `aarch64-darwin` https://github.com/NixOS/nixpkgs/pull/401421/checks?check_run_id=42859539302 should work. But, Ofborg cut the LLVM compilation short, causing all dependencies to fail.

`aarch64-linux` https://github.com/NixOS/nixpkgs/pull/401421/checks?check_run_id=42845979699 also failed, specifically with the Nix daemon _(unrelated to `koboldcpp` or `shaderc`)_. But, similar to `aarch64-darwin`, it should work
