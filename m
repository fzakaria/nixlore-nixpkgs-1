From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Wed, 02 Apr 2025 17:25:11 +0000
Message-ID: <385040.c2773245733@nixpkgs.nixlore.dev>
In-Reply-To: <385040@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#issuecomment-2773245733
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebasing again now that the issue with Nix 2.24.13 not building is resolved for me:

```console
$ git branch --show-current
movim-h2o
$ uname -srvm
Linux 6.12.21 #1-NixOS SMP PREEMPT_DYNAMIC Fri Mar 28 21:03:33 UTC 2025 x86_64
$ nix-build -A nixosTests.movim
/nix/store/damnvbyvrg5v9l69yy7fqzbmg666v1qv-vm-test-run-movim-ejabberd-h2o
/nix/store/69gk28pjahaicx14wkwl0vcx0zmnd43l-vm-test-run-movim-prosody-nginx
```
