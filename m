From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_13.cpupower
Date: Mon, 27 Jan 2025 12:26:51 +0000
Message-ID: <375865.c2615626362@nixpkgs.nixlore.dev>
In-Reply-To: <375865@nixpkgs.nixlore.dev>
References: <375865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375865#issuecomment-2615626362
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixed [#376078](https://github.com/NixOS/nixpkgs/pull/376078).

As a matter of fact, the build failiure did not seem to be fixed through the [backport of the mentioned pull request](https://github.com/NixOS/nixpkgs/pull/376651) on `nixos-24.11`.
```
nix build github:nixos/nixpkgs?rev=1ab3373f153b684a08e714f42fd38a42350c4272#linuxKernel.packages.linux_6_13.cpupower
``` 
(with 1ab3373f153b684a08e714f42fd38a42350c4272 being the merge commit of the pr) still fails.
