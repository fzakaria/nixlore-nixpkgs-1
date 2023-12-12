From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: 0.28.0 -> 0.29.1
Date: Tue, 12 Dec 2023 16:07:59 +0000
Message-ID: <272951.c1852343510@nixpkgs.nixlore.dev>
In-Reply-To: <272951@nixpkgs.nixlore.dev>
References: <272951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272951#issuecomment-1852343510
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were around 1200 packages that have been built, I had to restart it at the end that's why it says only 8.

Result of `nixpkgs-review pr 272951` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- picosnitch
- picosnitch.dist

  8 packages built:

- bcc (linuxKernel.packages.linux_4_19.bcc ,linuxKernel.packages.linux_4_19_hardened.bcc ,linuxKernel.packages.linux_5_10.bcc ,linuxKernel.packages.linux_5_10_hardened.bcc ,linuxKernel.packages.linux_5_15.bcc ,linuxKernel.packages.linux_5_15_hardened.bcc ,linuxKernel.packages.linux_5_4.bcc ,linuxKernel.packages.linux_5_4_hardened.bcc ,linuxKernel.packages.linux_6_1.bcc ,linuxKernel.packages.linux_6_1_hardened.bcc ,linuxKernel.packages.linux_6_5.bcc ,linuxKernel.packages.linux_6_5_hardened.bcc ,linuxKernel.packages.linux_6_6.bcc ,linuxKernel.packages.linux_hardened.bcc ,linuxKernel.packages.linux_latest_libre.bcc ,linuxKernel.packages.linux_libre.bcc ,linuxKernel.packages.linux_lqx.bcc ,linuxKernel.packages.linux_testing_bcachefs.bcc ,linuxKernel.packages.linux_xanmod.bcc ,linuxKernel.packages.linux_xanmod_latest.bcc ,linuxKernel.packages.linux_xanmod_stable.bcc ,linuxKernel.packages.linux_zen.bcc ,linuxPackages-libre.bcc ,linuxPackages.bcc ,linuxPackages_4_19_hardened.bcc ,linuxPackages_5_10_hardened.bcc ,linuxPackages_5_15_hardened.bcc ,linuxPackages_5_4_hardened.bcc ,linuxPackages_6_1_hardened.bcc ,linuxPackages_6_5_hardened.bcc ,linuxPackages_hardened.bcc ,linuxPackages_latest-libre.bcc ,linuxPackages_latest.bcc ,linuxPackages_lqx.bcc ,linuxPackages_testing_bcachefs.bcc ,linuxPackages_xanmod.bcc ,linuxPackages_xanmod_latest.bcc ,linuxPackages_xanmod_stable.bcc ,linuxPackages_zen.bcc)
- bcc.man (linuxKernel.packages.linux_4_19.bcc.man ,linuxKernel.packages.linux_4_19_hardened.bcc.man ,linuxKernel.packages.linux_5_10.bcc.man ,linuxKernel.packages.linux_5_10_hardened.bcc.man ,linuxKernel.packages.linux_5_15.bcc.man ,linuxKernel.packages.linux_5_15_hardened.bcc.man ,linuxKernel.packages.linux_5_4.bcc.man ,linuxKernel.packages.linux_5_4_hardened.bcc.man ,linuxKernel.packages.linux_6_1.bcc.man ,linuxKernel.packages.linux_6_1_hardened.bcc.man ,linuxKernel.packages.linux_6_5.bcc.man ,linuxKernel.packages.linux_6_5_hardened.bcc.man ,linuxKernel.packages.linux_6_6.bcc.man ,linuxKernel.packages.linux_hardened.bcc.man ,linuxKernel.packages.linux_latest_libre.bcc.man ,linuxKernel.packages.linux_libre.bcc.man ,linuxKernel.packages.linux_lqx.bcc.man ,linuxKernel.packages.linux_testing_bcachefs.bcc.man ,linuxKernel.packages.linux_xanmod.bcc.man ,linuxKernel.packages.linux_xanmod_latest.bcc.man ,linuxKernel.packages.linux_xanmod_stable.bcc.man ,linuxKernel.packages.linux_zen.bcc.man ,linuxPackages-libre.bcc.man ,linuxPackages.bcc.man ,linuxPackages_4_19_hardened.bcc.man ,linuxPackages_5_10_hardened.bcc.man ,linuxPackages_5_15_hardened.bcc.man ,linuxPackages_5_4_hardened.bcc.man ,linuxPackages_6_1_hardened.bcc.man ,linuxPackages_6_5_hardened.bcc.man ,linuxPackages_hardened.bcc.man ,linuxPackages_latest-libre.bcc.man ,linuxPackages_latest.bcc.man ,linuxPackages_lqx.bcc.man ,linuxPackages_testing_bcachefs.bcc.man ,linuxPackages_xanmod.bcc.man ,linuxPackages_xanmod_latest.bcc.man ,linuxPackages_xanmod_stable.bcc.man ,linuxPackages_zen.bcc.man)
- bpftrace (linuxKernel.packages.linux_4_19.bpftrace ,linuxKernel.packages.linux_4_19_hardened.bpftrace ,linuxKernel.packages.linux_5_10.bpftrace ,linuxKernel.packages.linux_5_10_hardened.bpftrace ,linuxKernel.packages.linux_5_15.bpftrace ,linuxKernel.packages.linux_5_15_hardened.bpftrace ,linuxKernel.packages.linux_5_4.bpftrace ,linuxKernel.packages.linux_5_4_hardened.bpftrace ,linuxKernel.packages.linux_6_1.bpftrace ,linuxKernel.packages.linux_6_1_hardened.bpftrace ,linuxKernel.packages.linux_6_5.bpftrace ,linuxKernel.packages.linux_6_5_hardened.bpftrace ,linuxKernel.packages.linux_6_6.bpftrace ,linuxKernel.packages.linux_hardened.bpftrace ,linuxKernel.packages.linux_latest_libre.bpftrace ,linuxKernel.packages.linux_libre.bpftrace ,linuxKernel.packages.linux_lqx.bpftrace ,linuxKernel.packages.linux_testing_bcachefs.bpftrace ,linuxKernel.packages.linux_xanmod.bpftrace ,linuxKernel.packages.linux_xanmod_latest.bpftrace ,linuxKernel.packages.linux_xanmod_stable.bpftrace ,linuxKernel.packages.linux_zen.bpftrace ,linuxPackages-libre.bpftrace ,linuxPackages.bpftrace ,linuxPackages_4_19_hardened.bpftrace ,linuxPackages_5_10_hardened.bpftrace ,linuxPackages_5_15_hardened.bpftrace ,linuxPackages_5_4_hardened.bpftrace ,linuxPackages_6_1_hardened.bpftrace ,linuxPackages_6_5_hardened.bpftrace ,linuxPackages_hardened.bpftrace ,linuxPackages_latest-libre.bpftrace ,linuxPackages_latest.bpftrace ,linuxPackages_lqx.bpftrace ,linuxPackages_testing_bcachefs.bpftrace ,linuxPackages_xanmod.bpftrace ,linuxPackages_xanmod_latest.bpftrace ,linuxPackages_xanmod_stable.bpftrace ,linuxPackages_zen.bpftrace)
- bpftrace.man (linuxKernel.packages.linux_4_19.bpftrace.man ,linuxKernel.packages.linux_4_19_hardened.bpftrace.man ,linuxKernel.packages.linux_5_10.bpftrace.man ,linuxKernel.packages.linux_5_10_hardened.bpftrace.man ,linuxKernel.packages.linux_5_15.bpftrace.man ,linuxKernel.packages.linux_5_15_hardened.bpftrace.man ,linuxKernel.packages.linux_5_4.bpftrace.man ,linuxKernel.packages.linux_5_4_hardened.bpftrace.man ,linuxKernel.packages.linux_6_1.bpftrace.man ,linuxKernel.packages.linux_6_1_hardened.bpftrace.man ,linuxKernel.packages.linux_6_5.bpftrace.man ,linuxKernel.packages.linux_6_5_hardened.bpftrace.man ,linuxKernel.packages.linux_6_6.bpftrace.man ,linuxKernel.packages.linux_hardened.bpftrace.man ,linuxKernel.packages.linux_latest_libre.bpftrace.man ,linuxKernel.packages.linux_libre.bpftrace.man ,linuxKernel.packages.linux_lqx.bpftrace.man ,linuxKernel.packages.linux_testing_bcachefs.bpftrace.man ,linuxKernel.packages.linux_xanmod.bpftrace.man ,linuxKernel.packages.linux_xanmod_latest.bpftrace.man ,linuxKernel.packages.linux_xanmod_stable.bpftrace.man ,linuxKernel.packages.linux_zen.bpftrace.man ,linuxPackages-libre.bpftrace.man ,linuxPackages.bpftrace.man ,linuxPackages_4_19_hardened.bpftrace.man ,linuxPackages_5_10_hardened.bpftrace.man ,linuxPackages_5_15_hardened.bpftrace.man ,linuxPackages_5_4_hardened.bpftrace.man ,linuxPackages_6_1_hardened.bpftrace.man ,linuxPackages_6_5_hardened.bpftrace.man ,linuxPackages_hardened.bpftrace.man ,linuxPackages_latest-libre.bpftrace.man ,linuxPackages_latest.bpftrace.man ,linuxPackages_lqx.bpftrace.man ,linuxPackages_testing_bcachefs.bpftrace.man ,linuxPackages_xanmod.bpftrace.man ,linuxPackages_xanmod_latest.bpftrace.man ,linuxPackages_xanmod_stable.bpftrace.man ,linuxPackages_zen.bpftrace.man)
- oci-seccomp-bpf-hook (linuxPackages.oci-seccomp-bpf-hook)
- oci-seccomp-bpf-hook.man (linuxPackages.oci-seccomp-bpf-hook.man)
- linuxPackages.system76-scheduler (linuxPackages-libre.system76-scheduler ,linuxPackages_4_19_hardened.system76-scheduler ,linuxPackages_5_10_hardened.system76-scheduler ,linuxPackages_5_15_hardened.system76-scheduler ,linuxPackages_5_4_hardened.system76-scheduler ,linuxPackages_6_1_hardened.system76-scheduler ,linuxPackages_6_5_hardened.system76-scheduler ,linuxPackages_hardened.system76-scheduler ,linuxPackages_latest-libre.system76-scheduler ,linuxPackages_latest.system76-scheduler ,linuxPackages_lqx.system76-scheduler ,linuxPackages_testing_bcachefs.system76-scheduler ,linuxPackages_xanmod.system76-scheduler ,linuxPackages_xanmod_latest.system76-scheduler ,linuxPackages_xanmod_stable.system76-scheduler ,linuxPackages_zen.system76-scheduler)
- sockdump

Log of the failed picosnitch package:
<pre>
copying src/websockets/datastructures.py -> build/lib.linux-x86_64-cpython-311/websockets
...skipping...
    self.run()
  File "/nix/store/hajny004gbxwysmrah0ws55110al3lss-python3-3.11.6/lib/python3.11/threading.py", line 982, in run
    self._target(*self._args, **self._kwargs)
  File "/nix/store/f7jqfa6l9ibpyaxwcvajqhynk7pjjd75-python3.11-websockets-11.0.3/lib/python3.11/site-packages/websockets/sync/server.py", line 221, in serve_forever
    poller.register(self.socket, selectors.EVENT_READ)
  File "/nix/store/hajny004gbxwysmrah0ws55110al3lss-python3-3.11.6/lib/python3.11/selectors.py", line 352, in register
    key = super().register(fileobj, events, data)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hajny004gbxwysmrah0ws55110al3lss-python3-3.11.6/lib/python3.11/selectors.py", line 238, in register
    key = SelectorKey(fileobj, self._fileobj_lookup(fileobj), events, data)
                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hajny004gbxwysmrah0ws55110al3lss-python3-3.11.6/lib/python3.11/selectors.py", line 225, in _fileobj_lookup
    return _fileobj_to_fd(fileobj)
           ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hajny004gbxwysmrah0ws55110al3lss-python3-3.11.6/lib/python3.11/selectors.py", line 42, in _fileobj_to_fd
    raise ValueError("Invalid file descriptor: {}".format(fd))
ValueError: Invalid file descriptor: -1
.Exception in thread Thread-500 (serve_forever):
Traceback (most recent call last):
  File "/nix/store/hajny004gbxwysmrah0ws55110al3lss-python3-3.11.6/lib/python3.11/threading.py", line 1045, in _bootstrap_inner
    self.run()
  File "/nix/store/hajny004gbxwysmrah0ws55110al3lss-python3-3.11.6/lib/python3.11/threading.py", line 982, in run
    self._target(*self._args, **self._kwargs)
  File "/nix/store/f7jqfa6l9ibpyaxwcvajqhynk7pjjd75-python3.11-websockets-11.0.3/lib/python3.11/site-packages/websockets/sync/server.py", line 221, in serve_forever
    poller.register(self.socket, selectors.EVENT_READ)
  File "/nix/store/hajny004gbxwysmrah0ws55110al3lss-python3-3.11.6/lib/python3.11/selectors.py", line 352, in register
    key = super().register(fileobj, events, data)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hajny004gbxwysmrah0ws55110al3lss-python3-3.11.6/lib/python3.11/selectors.py", line 238, in register
    key = SelectorKey(fileobj, self._fileobj_lookup(fileobj), events, data)
                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hajny004gbxwysmrah0ws55110al3lss-python3-3.11.6/lib/python3.11/selectors.py", line 225, in _fileobj_lookup
    return _fileobj_to_fd(fileobj)
           ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hajny004gbxwysmrah0ws55110al3lss-python3-3.11.6/lib/python3.11/selectors.py", line 42, in _fileobj_to_fd
    raise ValueError("Invalid file descriptor: {}".format(fd))
ValueError: Invalid file descriptor: -1
.................................................................................................................................................................................................................>
======================================================================
FAIL: test_server_shuts_down_and_waits_until_handlers_terminate (tests.legacy.test_client_server.SecureClientServerTests.test_server_shuts_down_and_waits_until_handlers_terminate)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/tests/legacy/test_client_server.py", line 119, in _decorate
    return func(self, *_args, **_kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/tests/legacy/test_client_server.py", line 1224, in test_server_shuts_down_and_waits_until_handlers_terminate
    self.assertFalse(server_ws.handler_task.done())
AssertionError: True is not false

----------------------------------------------------------------------
Ran 1284 tests in 3.593s

FAILED (failures=1, skipped=6)
/nix/store/n5b46v5qq4x46qb9ipbh1np1ibvgkzcf-stdenv-linux/setup: line 1557: pop_var_context: head of shell_variables not a function context
</pre>
