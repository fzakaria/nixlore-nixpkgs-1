From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_h2o:_2.3.0.20250130_=E2=86=92_2.3.0.20250417?=
Date: Thu, 17 Apr 2025 19:53:28 +0000
Message-ID: <399560.c2813882978@nixpkgs.nixlore.dev>
In-Reply-To: <399560@nixpkgs.nixlore.dev>
References: <399560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399560#issuecomment-2813882978
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ git branch --show-current
h2o-a5f5c212
$ git rev-parse HEAD
f07f594e51116aa43cd31d6cf895f1e794979fc2
$ uname -srvm
Linux 6.12.23 #1-NixOS SMP PREEMPT_DYNAMIC Thu Apr 10 12:39:41 UTC 2025 x86_64
$ nix-build -A nixosTests.h2o
/nix/store/hzj45lrz5jr0nv54anvb4xy101zvcr4h-vm-test-run-h2o-basic
/nix/store/chz2lqazl3cxb60kjnvcl1242wwv400k-vm-test-run-h2o-mruby
/nix/store/55p66vlchjiys91nn2n9i3cy54pjy5yz-vm-test-run-h2o-tls-recommendations
```
