From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_movim:_0.29.2_=E2=86=92_0.30?=
Date: Fri, 04 Apr 2025 12:39:28 +0000
Message-ID: <396020.c2778620540@nixpkgs.nixlore.dev>
In-Reply-To: <396020@nixpkgs.nixlore.dev>
References: <396020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396020#issuecomment-2778620540
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ git branch --show-current
movim-0.30
$ git rev-parse HEAD
79642eb580a285c1931a091a73016f5d3ae8eb4c
$ uname -srvm
Linux 6.12.21 #1-NixOS SMP PREEMPT_DYNAMIC Fri Mar 28 21:03:33 UTC 2025 x86_64
$ nix-build -A nixosTests.movim
/nix/store/729rr0ccm91156hpkw5mr1a0r33kbdwr-vm-test-run-movim-ejabberd-h2o
/nix/store/y19j99cgyld6sgjcbqkwpk697pva1yjp-vm-test-run-movim-prosody-nginx
```
