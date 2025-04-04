From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.starship: migrate to runTest
Date: Fri, 04 Apr 2025 16:07:21 +0000
Message-ID: <396019.c2779191377@nixpkgs.nixlore.dev>
In-Reply-To: <396019@nixpkgs.nixlore.dev>
References: <396019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396019#issuecomment-2779191377
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They pass locally. Hm.

```
(finished: waiting for unit default.target, in 11.15 seconds)
machine: must succeed: expect-bash
(finished: must succeed: expect-bash, in 0.16 seconds)
machine: must succeed: expect-fish
(finished: must succeed: expect-fish, in 0.28 seconds)
machine: must succeed: expect-zsh
(finished: must succeed: expect-zsh, in 3.12 seconds)
(finished: run the VM test script, in 14.82 seconds)
test script finished in 14.85s
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3.12)
kill vlan (pid 9)
(finished: cleanup, in 0.00 seconds)
/nix/store/qcxx9bbs8p2bsw7b4w87z681vg3wf54r-vm-test-run-starship

Compilation finished at Fri Apr  4 18:11:04, duration 55.1 s
```
