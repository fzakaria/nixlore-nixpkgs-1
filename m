From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpi: Silent crashing on for multi-node jobs since NixOS-24.11
Date: Wed, 29 Jan 2025 11:14:40 +0000
Message-ID: <377616.c2621357958@nixpkgs.nixlore.dev>
In-Reply-To: <377616@nixpkgs.nixlore.dev>
References: <377616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377616#issuecomment-2621357958
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### Additional context
>
>   * NixOS-unstable does also not work
>   * NixOS-24.05 works perfectly fine, `nix shell nixpkgs/nixos-24.05#mpi --command mpiexec hostname`.

I won't sure I'd be able to help, but isn't this text contradicting the following text?

> ### Steps to reproduce
> 
>   * Get a multinode job from SLURM or otherwise, e.g. in my case `srun -N 2 --ntasks-per-node=4 -t 00:10:00 --mem=4G --srun pty bash`
>   * run a simple test, e.g. `nix shell nixpkgs/nixos-24.11#mpi --command mpiexec hostname`

What exactly works and what doesn't?
