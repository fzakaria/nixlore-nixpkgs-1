From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.numpy_2: 2.0.1 -> 2.1.0
Date: Wed, 21 Aug 2024 11:22:55 +0000
Message-ID: <336284.c2301813116@nixpkgs.nixlore.dev>
In-Reply-To: <336284@nixpkgs.nixlore.dev>
References: <336284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336284#issuecomment-2301813116
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the `numba` log on `aarch64-darwin`:
```
Running phase: installCheckPhase
install: skipping file '/dev/fd/63', as it was replaced while being copied
/private/tmp/nix-build-python3.11-numba-0.60.0-unstable-2024-08-14.drv-0/tmp.MS5DfUHnaQ /private/tmp/nix-build-python3.11-numba-0.60.0-unstable-2024-08-14.drv-0/source
Parallel: 13. Serial: 0
Process SyncManager-1:
Traceback (most recent call last):
  File "/nix/store/kcm5282kss1mnil624lccr7y8wqg75vk-python3-3.11.9/lib/python3.11/multiprocessing/process.py", line 314, in _bootstrap
    self.run()
  File "/nix/store/kcm5282kss1mnil624lccr7y8wqg75vk-python3-3.11.9/lib/python3.11/multiprocessing/process.py", line 108, in run
    self._target(*self._args, **self._kwargs)
  File "/nix/store/kcm5282kss1mnil624lccr7y8wqg75vk-python3-3.11.9/lib/python3.11/multiprocessing/managers.py", line 592, in _run_server
    server = cls._Server(registry, address, authkey, serializer)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/kcm5282kss1mnil624lccr7y8wqg75vk-python3-3.11.9/lib/python3.11/multiprocessing/managers.py", line 156, in __init__
    self.listener = Listener(address=address, backlog=128)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/kcm5282kss1mnil624lccr7y8wqg75vk-python3-3.11.9/lib/python3.11/multiprocessing/connection.py", line 464, in __init__
    self._listener = SocketListener(address, family, backlog)
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/kcm5282kss1mnil624lccr7y8wqg75vk-python3-3.11.9/lib/python3.11/multiprocessing/connection.py", line 608, in __init__
    self._socket.bind(address)
OSError: AF_UNIX path too long
Traceback (most recent call last):
  File "<frozen runpy>", line 198, in _run_module_as_main
  File "<frozen runpy>", line 88, in _run_code
  File "/nix/store/bwlm5zrzab23wjf5qp3iapyrm1h8xh5r-python3.11-numba-0.60.0-unstable-2024-08-14/lib/python3.11/site-packages/numba/runtests.py", line 9, in <module>
    sys.exit(0 if _main(sys.argv) else 1)
                  ^^^^^^^^^^^^^^^
  File "/nix/store/bwlm5zrzab23wjf5qp3iapyrm1h8xh5r-python3.11-numba-0.60.0-unstable-2024-08-14/lib/python3.11/site-packages/numba/testing/_runtests.py", line 25, in _main
    return run_tests(argv, defaultTest='numba.tests',
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/bwlm5zrzab23wjf5qp3iapyrm1h8xh5r-python3.11-numba-0.60.0-unstable-2024-08-14/lib/python3.11/site-packages/numba/testing/__init__.py", line 54, in run_tests
    prog = NumbaTestProgram(argv=argv,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/bwlm5zrzab23wjf5qp3iapyrm1h8xh5r-python3.11-numba-0.60.0-unstable-2024-08-14/lib/python3.11/site-packages/numba/testing/main.py", line 207, in __init__
    super(NumbaTestProgram, self).__init__(*args, **kwargs)
  File "/nix/store/kcm5282kss1mnil624lccr7y8wqg75vk-python3-3.11.9/lib/python3.11/unittest/main.py", line 102, in __init__
    self.runTests()
  File "/nix/store/bwlm5zrzab23wjf5qp3iapyrm1h8xh5r-python3.11-numba-0.60.0-unstable-2024-08-14/lib/python3.11/site-packages/numba/testing/main.py", line 386, in runTests
    run_tests_real()
  File "/nix/store/bwlm5zrzab23wjf5qp3iapyrm1h8xh5r-python3.11-numba-0.60.0-unstable-2024-08-14/lib/python3.11/site-packages/numba/testing/main.py", line 371, in run_tests_real
    super(NumbaTestProgram, self).runTests()
  File "/nix/store/kcm5282kss1mnil624lccr7y8wqg75vk-python3-3.11.9/lib/python3.11/unittest/main.py", line 274, in runTests
    self.result = testRunner.run(self.test)
                  ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/bwlm5zrzab23wjf5qp3iapyrm1h8xh5r-python3.11-numba-0.60.0-unstable-2024-08-14/lib/python3.11/site-packages/numba/testing/main.py", line 976, in run
    result = super(ParallelTestRunner, self).run(self._run_inner)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/kcm5282kss1mnil624lccr7y8wqg75vk-python3-3.11.9/lib/python3.11/unittest/runner.py", line 217, in run
    test(result)
  File "/nix/store/bwlm5zrzab23wjf5qp3iapyrm1h8xh5r-python3.11-numba-0.60.0-unstable-2024-08-14/lib/python3.11/site-packages/numba/testing/main.py", line 894, in _run_inner
    with multiprocessing.Manager() as manager:
         ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/kcm5282kss1mnil624lccr7y8wqg75vk-python3-3.11.9/lib/python3.11/multiprocessing/context.py", line 57, in Manager
    m.start()
  File "/nix/store/kcm5282kss1mnil624lccr7y8wqg75vk-python3-3.11.9/lib/python3.11/multiprocessing/managers.py", line 567, in start
    self._address = reader.recv()
                    ^^^^^^^^^^^^^
  File "/nix/store/kcm5282kss1mnil624lccr7y8wqg75vk-python3-3.11.9/lib/python3.11/multiprocessing/connection.py", line 250, in recv
    buf = self._recv_bytes()
          ^^^^^^^^^^^^^^^^^^
  File "/nix/store/kcm5282kss1mnil624lccr7y8wqg75vk-python3-3.11.9/lib/python3.11/multiprocessing/connection.py", line 430, in _recv_bytes
    buf = self._recv(4)
          ^^^^^^^^^^^^^
  File "/nix/store/kcm5282kss1mnil624lccr7y8wqg75vk-python3-3.11.9/lib/python3.11/multiprocessing/connection.py", line 399, in _recv
    raise EOFError
EOFError
```
