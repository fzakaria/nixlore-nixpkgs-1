From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Tue, 18 Mar 2025 18:01:15 +0000
Message-ID: <385040.c2734252020@nixpkgs.nixlore.dev>
In-Reply-To: <385040@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#issuecomment-2734252020
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ uname -srvp
Linux 6.12.19 #1-NixOS SMP PREEMPT_DYNAMIC Thu Mar 13 12:02:20 UTC 2025 unknown
$ nix-build -A nixosTests.movim
/nix/store/l4f9p62kyvqghgy39kfrsn4qcb4f9k4y-vm-test-run-movim-ejabberd-h2o
/nix/store/q1v66mdzr7hrdfs3vcl4l4isxrfk2ld4-vm-test-run-movim-prosody-nginx
```

^ now is named `vm-test-run-movim-prosody-nginx` instead of `vm-test-run-movim-prosody-ejabberd`
