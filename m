From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-show-asm: 0.2.25 -> 0.2.28
Date: Sat, 20 Jan 2024 00:51:39 +0000
Message-ID: <281810.c1901477243@nixpkgs.nixlore.dev>
In-Reply-To: <281810@nixpkgs.nixlore.dev>
References: <281810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281810#issuecomment-1901477243
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the log of the `passthru.tests` run on the master before the merge.
This bump does not seem to be related to the above failure.
```
❯ nom-build -A cargo-show-asm.tests
this derivation will be built:
  /nix/store/gs6bvbravfirq8zcidsvdjwa94f928hc-test-basic.drv
this path will be fetched (0.99 MiB download, 4.21 MiB unpacked):
  /nix/store/v861fs9426lijbyvc0glphakw15ibw2j-cargo-show-asm-0.2.25
copying path '/nix/store/v861fs9426lijbyvc0glphakw15ibw2j-cargo-show-asm-0.2.25' from 'https://cache.nixos.org'
test-basic> building '/nix/store/gs6bvbravfirq8zcidsvdjwa94f928hc-test-basic.drv'
test-basic>    Compiling add v0.0.0 (/build)
test-basic>     Finished release [optimized] target(s) in 0.12s
test-basic> 
test-basic> Can't find any items matching "add::add"
error: builder for '/nix/store/gs6bvbravfirq8zcidsvdjwa94f928hc-test-basic.drv' failed with exit code 1;
       last 4 log lines:
       >    Compiling add v0.0.0 (/build)
       >     Finished release [optimized] target(s) in 0.12s
       >
       > Can't find any items matching "add::add"
       For full logs, run 'nix log /nix/store/gs6bvbravfirq8zcidsvdjwa94f928hc-test-basic.drv'.
```
