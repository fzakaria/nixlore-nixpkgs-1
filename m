From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: add fake libgcc
Date: Sat, 05 Apr 2025 01:53:12 +0000
Message-ID: <330037.c2780130349@nixpkgs.nixlore.dev>
In-Reply-To: <330037@nixpkgs.nixlore.dev>
References: <330037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330037#issuecomment-2780130349
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Good to merge if `nix-build -A tests.rust-hooks` still works.
> > 
> > 
> > `error: attribute 'rust-hooks' in selection path 'tests.rust-hooks' not found`
> 
> You need to rebase onto #379269

Gave it a try, 215 builds and 0 failures.
```
/nix/store/c6i71bf0yc07gsdw91ihwd6l2ydnbf68-test-cargoBuildHook
/nix/store/zb36q7a76bydpz4sia47sjy16bvqq2xg-test-cargoCheckHook
/nix/store/n873mjr4m5g66mrb9r5qh2q9yiiqbr1q-test-cargoInstallHook
/nix/store/lmmi0hqr4xxmrwjjng2dgfn6k8fmw5l6-test-cargoNextestHook
/nix/store/g4ljyv5jpw29dp5bx3g5dkr6xijcl59q-test-cargoSetupHook
```
