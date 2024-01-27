From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/zfs: fix using wrong package in tests; minor cleanup
Date: Sat, 27 Jan 2024 20:47:28 +0000
Message-ID: <284263.c1913331486@nixpkgs.nixlore.dev>
In-Reply-To: <284263@nixpkgs.nixlore.dev>
References: <284263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284263#issuecomment-1913331486
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good on aarch64

```
─❯ nix-build -A nixosTests.zfs
/nix/store/p6cl31i5fzn0p8i0bmg62gdhcxml6lbw-vm-test-run-multi-disk-zfs
/nix/store/0a482yqh9f5z1b286gk2g6lzphcsf4jl-vm-test-run-installer-zfs-root
/nix/store/w8jkjywbfmjv3amvml1sp0g0d5n4dmcv-vm-test-run-installer-separateBootZfs
/nix/store/3jy87dp12s4f7vaxvh4qybrl0h9r56i0-vm-test-run-zfs-2.1-series
/nix/store/8s8px3h1pzqq7jrp12hcszbfffapcn9j-vm-test-run-zfs-stable
/nix/store/jxhjwqdby8khqnqi3fz1bvgbjxa8gcfb-vm-test-run-zfs-unstable
/nix/store/x07rv6rfs898l3mwwhmc77lz8y6nlsv5-vm-test-run-zfs-unstable
```
