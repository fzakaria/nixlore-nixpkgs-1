From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix eval ".#pkgsCross.aarch64-multiplatform"` loops
Date: Thu, 12 Sep 2024 04:32:30 +0000
Message-ID: <341274.c2345250669@nixpkgs.nixlore.dev>
In-Reply-To: <341274@nixpkgs.nixlore.dev>
References: <341274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341274#issuecomment-2345250669
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Artturin i think it's a nix flake bug
> 
> you can use `nix eval --raw .#pkgsCross.aarch64-multiplatform`
> 
> this was fixed in newer nix [nix.dev/manual/nix/2.23/release-notes/rl-2.22#other-changes](https://nix.dev/manual/nix/2.23/release-notes/rl-2.22#other-changes)

Nope not that 
```
$ nix eval ".#pkgsCross.aarch64-multiplatform.bash"
«derivation /nix/store/bxx2gz4y3myac4db5q0p102f910n1yd0-bash-aarch64-unknown-linux-gnu-5.2p32.drv»
```
