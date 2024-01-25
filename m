From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Thu, 25 Jan 2024 00:48:11 +0000
Message-ID: <282184.c1909163731@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1909163731
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry but I was not able to find the build for cuda11. I saw the ones under cuda11_plugins, but not under cuda11. Are they the same?

Search https://storage.googleapis.com/jax-releases for "cuda11/jaxlib-0.4.23" and you'll find them. This link
https://github.com/NixOS/nixpkgs/blob/559ddda570f61c4b66fb53162db7ce781c818f9f/pkgs/development/python-modules/jaxlib/bin.nix#L121
seems to be outdated, or at least not actively maintained by upstream. We should prob update the comment to point to https://storage.googleapis.com/jax-releases instead.
