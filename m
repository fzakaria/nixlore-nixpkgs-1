From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.latest: 560.35.03 -> 565.77
Date: Thu, 05 Dec 2024 19:09:12 +0000
Message-ID: <362162.c2521197244@nixpkgs.nixlore.dev>
In-Reply-To: <362162@nixpkgs.nixlore.dev>
References: <362162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362162#issuecomment-2521197244
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
xpra> Traceback (most recent call last):
xpra>   File "/build/source/nix_run_setup", line 8, in <module>
xpra>     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
xpra>   File "setup.py", line 2560, in <module>
xpra>     r = subprocess.Popen(["./fs/bin/build_cuda_kernels.py"]+rebuild, env=env).wait()
xpra>         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
xpra>   File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/subprocess.py", line 1026, in __init__
xpra>     self._execute_child(args, executable, preexec_fn, close_fds,
xpra>   File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/subprocess.py", line 1955, in _execute_child
xpra>     raise child_exception_type(errno_num, err_msg, err_filename)
xpra> FileNotFoundError: [Errno 2] No such file or directory: './fs/bin/build_cuda_kernels.py'
```
`xpra` maintainers:  @offline @numinit @mvnetbiz
