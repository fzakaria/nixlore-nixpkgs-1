From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Tue, 01 Apr 2025 20:49:52 +0000
Message-ID: <385040.c2770652363@nixpkgs.nixlore.dev>
In-Reply-To: <385040@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#issuecomment-2770652363
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ git branch --show-current
movim-h2o
$ uname -srvm
Linux 6.12.21 #1-NixOS SMP PREEMPT_DYNAMIC Fri Mar 28 21:03:33 UTC 2025 x86_64
$ nix-build -A nixosTests.movim
/nix/store/mb4i87jckz0cgk13wg5glya8sldrf371-vm-test-run-movim-ejabberd-h2o
/nix/store/xbj90qc0bj4jq6igfiyxi4czcr7134i6-vm-test-run-movim-prosody-nginx
```
