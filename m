From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Sat, 20 Jan 2024 01:47:34 +0000
Message-ID: <282184.c1901580184@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1901580184
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also please gist the outputs of `LD_DEBUG=libs python ...` demonstrating which implementation of jaxlib ends up being loaded, and whether a search for `libcuda.so` is attempted

Thanks. Let me put the stderr log here:

[jax.log](https://github.com/NixOS/nixpkgs/files/13996172/jax.log)

The log is very huge. I tried to search for `libcuda.so` and it did not come back with anything. I am trying to see how `jaxlib` is loaded from it.
