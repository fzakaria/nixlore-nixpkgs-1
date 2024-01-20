From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Sat, 20 Jan 2024 01:53:15 +0000
Message-ID: <282184.c1901582874@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1901582874
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is trying to load from `/nix/store/28r0fhcqqykrdfx5kqzwzqqjakn92n12-python3.11-jaxlib-0.4.20/`, but I am not sure whether it is the GPU-enabled one or not.

I tend to think the above is the GPU-enabled `jaxlib` because if I specify `jaxWithoutCuda` in the dev shell, it loads `/nix/store/pbr3712q0rc0aaw1yrw2mlgh690qic9c-python3.11-jaxlib-0.4.20` instead.
