From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: using cuda-maintainers cache in a flake
Date: Thu, 26 Sep 2024 23:49:45 +0000
Message-ID: <343816.c2378132126@nixpkgs.nixlore.dev>
In-Reply-To: <343816@nixpkgs.nixlore.dev>
References: <343816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343816#issuecomment-2378132126
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tensorflow gives 404 on cachix

Not sure why wasn't pushed but it is in the cache now.

```
$ /nix/store/63hlbwc0z676wyg1gh428s0rw5y7qq0f-cachix-1.7.4-bin/bin/cachix push nix-community /nix/store/9a5mdcn70zppn34mrc19hi0rxs7n4yyx-python3.11-tensorflow-gpu-2.13.0
Pushing 4 paths (204 are already present) using zstd to cache nix-community ⏳
```
