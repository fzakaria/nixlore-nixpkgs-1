From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ethercat: Kernel module, documentation, NixOS module and VM test
Date: Wed, 10 Apr 2024 10:55:02 +0000
Message-ID: <302959.c2047209289@nixpkgs.nixlore.dev>
In-Reply-To: <302959@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959#issuecomment-2047209289
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some feedback is welcome about my usage of `common.nix` in this PR.

It is currently just a plain set of shared attributes of the package and kernel-module derivations.
But I think maybe even cleaner if common itself is a derivation, and we simply override attributes specific for the package and the kernel module?

Using the exact same derivation does not work as standard packages are build independently from a kernel...
