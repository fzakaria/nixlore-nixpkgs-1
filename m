From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages: don't depend on setup hooks' bash eval (part with fewer rebuilds)
Date: Sat, 09 Nov 2024 23:29:53 +0000
Message-ID: <354811.c2466501571@nixpkgs.nixlore.dev>
In-Reply-To: <354811@nixpkgs.nixlore.dev>
References: <354811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354811#issuecomment-2466501571
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`github:NixOS/nixpkgs#legacyPackages.aarch64-linux.conan` already builds on `master`, and the build seems to be inside the binary cache. It is a new failure.

Here is the build log of the failed build:
https://nixbuild.net/builds/3430998?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxCLAyINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgko7txQYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFENa00QESJAgAEiB43J0cbeJ0O_4LYoJjk06GjdQQjPtig79nv5blntuyqRpAx3MEU7748bAa76fjThvxu8nnZ4QXOmoHfSmqqEx-_uI-vIFQ0VhCIaS6uxtTm_OdCEe8IxX5TBWlb89a7g04DiIiCiCFpJ4UNuvp1VTdU5gM7de983cLPO3XikpfBD8OIo3EVA==
