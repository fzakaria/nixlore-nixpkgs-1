From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-fastly-exporter: 10.4.0 -> 10.5.0
Date: Sat, 12 Dec 2026 03:39:06 +0000
Message-ID: <601143.c7643600390@nixpkgs.nixlore.dev>
In-Reply-To: <601143@nixpkgs.nixlore.dev>
References: <601143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601143#issuecomment-7643600390
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601143 --additional-package prometheus-fastly-exporter.tests`
Commit: `51958f16f0934e571b0f1943eada28d34cfe891c`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- prometheus-fastly-exporter.tests.fastly

  ✅ 1 package built:

- prometheus-fastly-exporter

---

prometheus-fastly-exporter.tests.fastly
<pre>[0.40s] !!!         command=command,
[0.40s] !!!         ^^^^^^^^^^^^^^^^
[0.40s] !!!     ...&lt;2 lines&gt;...
[0.40s] !!!         timeout=as_timedelta(timeout) if timeout is not None else None,
[0.40s] !!!         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[0.40s] !!!     )
[0.40s] !!!     ^
[0.40s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2065, in _execute
[0.40s] !!!     container_pid = self.get_systemd_process
[0.40s] !!!                     ^^^^^^^^^^^^^^^^^^^^^^^^
[0.40s] !!!   File &quot;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/functools.py&quot;, line 1126, in __get__
[0.40s] !!!     val = self.func(instance)
[0.40s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2035, in get_systemd_process
[0.40s] !!!     raise MachineError(
[0.40s] !!!         f&quot;{self.name}: systemd-nspawn process exited unexpectedly&quot;
[0.40s] !!!     )
[0.40s] !!! test_driver.errors.MachineError: machine: systemd-nspawn process exited unexpectedly
[0.40s] cleanup
[0.40s] kill NspawnMachine (pid 52)
[0.40s] (finished: cleanup, in 0.00 seconds)</pre>
