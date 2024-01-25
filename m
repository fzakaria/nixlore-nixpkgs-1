From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Thu, 25 Jan 2024 18:17:12 +0000
Message-ID: <282184.c1910744779@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1910744779
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the JAX folks claim that this ought to be possible: https://jax.readthedocs.io/en/latest/installation.html#nvidia-gpu

I also read about that, but my experiment wasn't successful, for example, it will panic about JAX being built with 12020 but the current CUDA version is 12000
