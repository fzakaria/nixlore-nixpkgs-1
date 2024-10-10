From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.kernels.linux_zen: 6.10.9-zen1 -> 6.11.2-zen1; linuxKernel.kernels.linux_lqx: 6.10.9-lqx1 -> 6.11.2-lqx1
Date: Thu, 10 Oct 2024 19:00:19 +0000
Message-ID: <347734.c2405834054@nixpkgs.nixlore.dev>
In-Reply-To: <347734@nixpkgs.nixlore.dev>
References: <347734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347734#issuecomment-2405834054
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build .#linuxKernel.kernels.linux_lqx --print-build-logs -v --show-trace` for the latest 6.11.3-lqx1 version failed with:
```
error: option not set correctly: Z3FOLD (wanted 'y', got 'm')
error: unused option: ZSWAP_ZPOOL_DEFAULT_Z3FOLD
```
Going to revert back to 6.11.2-lqx1 for this PR.
