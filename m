From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Openblas: increase NUM_THREADS to 256
Date: Sun, 28 Sep 2025 11:43:34 +0000
Message-ID: <398532.c3343026430@nixpkgs.nixlore.dev>
In-Reply-To: <398532@nixpkgs.nixlore.dev>
References: <398532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398532#issuecomment-3343026430
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

debian has upgrade the num to 128 ref: https://salsa.debian.org/science-team/openblas/-/blob/master/debian/rules?ref_type=heads#L33
I suggest setting the NUM_THREADS = 384 as the NR_CPUS we set in linux common config
https://github.com/NixOS/nixpkgs/blob/c7e96dbb2353659a1a40161b0dd82cbbaa160f49/pkgs/os-specific/linux/kernel/common-config.nix#L1395

also targetting staging.
