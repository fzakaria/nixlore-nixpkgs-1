From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 3.1.73 -> 4.0.8
Date: Sat, 08 Feb 2025 06:21:24 +0000
Message-ID: <380263.c2644534360@nixpkgs.nixlore.dev>
In-Reply-To: <380263@nixpkgs.nixlore.dev>
References: <380263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380263#issuecomment-2644534360
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
binaryen> ======================================================================
binaryen> ERROR: setUpClass (test.unit.test_cluster_fuzz.ClusterFuzz)
binaryen> ----------------------------------------------------------------------
binaryen> Traceback (most recent call last):
binaryen>   File "/build/source/test/unit/test_cluster_fuzz.py", line 41, in setUpClass
binaryen>     shared.run_process(cmd)
binaryen>   File "/build/source/scripts/test/shared.py", line 323, in run_process
binaryen>     ret = subprocess.run(cmd, check=check, input=input, *args, **kw)
binaryen>           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
binaryen>   File "/nix/store/rfm2viz8cpyahnmraaayhmki7v9767gg-python3-3.12.8/lib/python3.12/subprocess.py", line 548, in run
binaryen>     with Popen(*popenargs, **kwargs) as process:
binaryen>          ^^^^^^^^^^^^^^^^^^^^^^^^^^^
binaryen>   File "/nix/store/rfm2viz8cpyahnmraaayhmki7v9767gg-python3-3.12.8/lib/python3.12/subprocess.py", line 1026, in __init__
binaryen>     self._execute_child(args, executable, preexec_fn, close_fds,
binaryen>   File "/nix/store/rfm2viz8cpyahnmraaayhmki7v9767gg-python3-3.12.8/lib/python3.12/subprocess.py", line 1955, in _execute_child
binaryen>     raise child_exception_type(errno_num, err_msg, err_filename)
binaryen> FileNotFoundError: [Errno 2] No such file or directory: '/build/source/scripts/bundle_clusterfuzz.py'
binaryen>
binaryen> ----------------------------------------------------------------------
binaryen> Ran 7 tests in 1.501s
binaryen>
binaryen> FAILED (errors=1)
binaryen> Traceback (most recent call last):
binaryen>   File "/build/source/build/../check.py", line 408, in <module>
binaryen>     sys.exit(main())
binaryen>              ^^^^^^
binaryen>   File "/build/source/build/../check.py", line 391, in main
binaryen>     TEST_SUITES[test]()
binaryen>   File "/build/source/build/../check.py", line 317, in run_unittest
binaryen>     raise Exception("unittest failed")
binaryen> Exception: unittest failed
```
