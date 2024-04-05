From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GLIBC 2.38 linking error with fsanitize with nixpkgs/nixos-23.11
Date: Fri, 05 Apr 2024 18:10:00 +0000
Message-ID: <279706.c2040363676@nixpkgs.nixlore.dev>
In-Reply-To: <279706@nixpkgs.nixlore.dev>
References: <279706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279706#issuecomment-2040363676
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing this bug with NixOS 23.11, using Rust and `libcpuid` via `cpuid-rs`.

Currently working on using the NixOS 23.05 Flake input, so I can still work on my project, but this should be bumped for examination in prep for next NixOS release.
