From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: improve the handling of cuda_compat
Date: Sun, 07 Jan 2024 14:06:16 +0000
Message-ID: <273797.c1880069542@nixpkgs.nixlore.dev>
In-Reply-To: <273797@nixpkgs.nixlore.dev>
References: <273797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273797#issuecomment-1880069542
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, instead of adjust nixglhost we could just push https://github.com/NixOS/nixpkgs/pull/248547 forward. Then `nixglhost saxpy` becomes `LD_FALLBACK_PATH=/usr/lib/aarch64-linux-gnu/tegra`. I'll see if I can afford to rebase that on master and build some samples to run on jetson (not sure how long the bootstrap chain is)
