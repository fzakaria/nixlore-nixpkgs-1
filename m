From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/33]_rocmPackages.*_5.7.1=E2=86=92_6.0.2?=
Date: Sun, 24 Mar 2024 12:06:15 +0000
Message-ID: <287846.c2016787485@nixpkgs.nixlore.dev>
In-Reply-To: <287846@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846#issuecomment-2016787485
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also rocblas times out on hydra: https://hydra.nixos.org/build/254017164

I don't understand why `rocblas` times out, but other derivations that take much longer to build, like `composable_kernel`, do not.

`rocsovler`is the only ROCm package that I could find that has an explicit timeout set:
https://github.com/mschwaig/nixpkgs/blob/9a4f48bb251a2275293a85611a503b46bbdcf9cb/pkgs/development/rocm-modules/6/rocsolver/default.nix#L88-L98

How should we address this issue?
