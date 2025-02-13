From: "conroy-cheers" <conroy-cheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: only use zerocallusedregs on gcc11+ x86, aarch64
Date: Thu, 13 Feb 2025 03:08:35 +0000
Message-ID: <377690.c2655353324@nixpkgs.nixlore.dev>
In-Reply-To: <377690@nixpkgs.nixlore.dev>
References: <377690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377690#issuecomment-2655353324
X-GitHub-Login: conroy-cheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, I originally ran into this compiling embedded firmware for `cortex-m0`, which would be the `armv6-m` arch. Perhaps we can run a minimal test for each of GCC's supported architectures to see which support the flag.
