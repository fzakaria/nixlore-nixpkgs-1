From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Thu, 25 Jan 2024 19:42:22 +0000
Message-ID: <282184.c1910868904@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1910868904
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar here, I am not that familiar with jax's bazel `BUILD` code. Would like to provide some information here.

`jaxlib-0.4.4` with CUDA 11.7 works, and at that time `jaxlib/default.nix` looks pretty much the same:

https://github.com/NixOS/nixpkgs/blob/bf9e6fe9b852ea9185b9d495dc974491d4fbf355/pkgs/development/python-modules/jaxlib/default.nix#L198-L220
