From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Tue, 23 Jan 2024 00:29:06 +0000
Message-ID: <282184.c1905075692@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1905075692
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Btw, I'm curious: does `python3Packages.jaxlib-bin` work any better for you on master? We don't have a CUDA alias for that one, so you'll need to set `config.cudaSupport = true`

Tried `jaxlib-bin`. Seeing the following error:

```console
>>> import jaxlib.xla_client
2024-01-22 16:27:55.773987: I external/tsl/tsl/cuda/cudart_stub.cc:31] Could not find cuda drivers on your machine, GPU will not be used.
```
