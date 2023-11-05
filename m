From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: NVCC aarch64 intrinsics are unsupported
Date: Sun, 05 Nov 2023 22:59:39 +0000
Message-ID: <264599.c1793873657@nixpkgs.nixlore.dev>
In-Reply-To: <264599@nixpkgs.nixlore.dev>
References: <264599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264599#issuecomment-1793873657
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... are you open to reviewing changes that possibly affect this patch? This includes at least glibc version upgrades and changes to the patch itself.

I am!

> AFAIU I won't be able to do that without nvidia hardware, so I can't do that, correct? 

Nah, it's a build failure and the build only requires the CPU. You'd run into this so long as `config.cudaSupport = true` and you're building for (or on) `aarch64-linux`.

> If so, please add a note about you maintaining the patch above the inclusion in common.nix.

Will do!
