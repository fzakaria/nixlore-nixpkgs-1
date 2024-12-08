From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: jaxlib with ROCm support
Date: Sun, 08 Dec 2024 04:11:09 +0000
Message-ID: <302676.c2525409592@nixpkgs.nixlore.dev>
In-Reply-To: <302676@nixpkgs.nixlore.dev>
References: <302676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302676#issuecomment-2525409592
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After gaining some knowledge about how to package projects, I was thinking of tackling jax and jaxlib, especially since AMD GPUs seem to be stable now (at least on the [repository under supported platforms](https://github.com/jax-ml/jax?tab=readme-ov-file#supported-platforms) it does not say experimental anymore. Still, the website does... maybe it still needs to be updated?).

Nevertheless, there is a [binary version](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/development/python-modules/jaxlib/bin.nix) of jaxlib now, which fetches the wheels. I was thinking of creating a rolled-back version, more precisely 0.4.26, since that is the last version to support rocm version 5 (5.7.0), which is close enough to the rocm version 5 of nixpkgs (5.7.1). Having a working binary would be a good start for now before attempting to build it from source.
