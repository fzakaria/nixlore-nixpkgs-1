From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.soundfile: 0.12.1 -> 0.13.1
Date: Mon, 27 Jan 2025 04:33:12 +0000
Message-ID: <371712.c2614830150@nixpkgs.nixlore.dev>
In-Reply-To: <371712@nixpkgs.nixlore.dev>
References: <371712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371712#issuecomment-2614830150
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Process SyncManager-4:
Traceback (most recent call last):
  File "/nix/store/ffxlyz7jrxxyxg70cn3h961lr91lan2j-python3-3.12.8/lib/python3.12/multiprocessing/process.py", line 314, in _bootstrap
    self.run()
  File "/nix/store/ffxlyz7jrxxyxg70cn3h961lr91lan2j-python3-3.12.8/lib/python3.12/multiprocessing/process.py", line 108, in run
    self._target(*self._args, **self._kwargs)
  File "/nix/store/ffxlyz7jrxxyxg70cn3h961lr91lan2j-python3-3.12.8/lib/python3.12/multiprocessing/managers.py", line 591, in _run_server
    server = cls._Server(registry, address, authkey, serializer)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ffxlyz7jrxxyxg70cn3h961lr91lan2j-python3-3.12.8/lib/python3.12/multiprocessing/managers.py", line 156, in __init__
    self.listener = Listener(address=address, backlog=128)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ffxlyz7jrxxyxg70cn3h961lr91lan2j-python3-3.12.8/lib/python3.12/multiprocessing/connection.py", line 464, in __init__
    self._listener = SocketListener(address, family, backlog)
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ffxlyz7jrxxyxg70cn3h961lr91lan2j-python3-3.12.8/lib/python3.12/multiprocessing/connection.py", line 608, in __init__
    self._socket.bind(address)
PermissionError: [Errno 1] Operation not permitted
=============================== warnings summary ===============================
tests/test_multiprocess_write.py::GlobalWriterTest::test_flush
tests/test_multiprocess_write.py::GlobalWriterTest::test_flush_after_close
tests/test_multiprocess_write.py::GlobalWriterTest::test_flush_timer_is_long_so_data_is_not_there
tests/test_multiprocess_write.py::GlobalWriterTest::test_writer
  /nix/store/ffxlyz7jrxxyxg70cn3h961lr91lan2j-python3-3.12.8/lib/python3.12/multiprocessing/popen_fork.py:66: DeprecationWarning: This process (pid=58083) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

tests/test_utils.py::UtilsTest::test_prepare_video
tests/test_writer.py::WriterTest::test_writer
  /nix/var/nix-build-python3.12-tensorboardx-2.6.2.drv-0/source/tensorboardX/utils.py:63: DeprecationWarning: `newshape` keyword argument is deprecated, use `shape=...` or pass shape positionally instead. (deprecated in NumPy 2.1)
    V = np.reshape(V, newshape=(n_rows, n_cols, t, c, h, w))

tests/test_utils.py::UtilsTest::test_prepare_video
tests/test_writer.py::WriterTest::test_writer
  /nix/var/nix-build-python3.12-tensorboardx-2.6.2.drv-0/source/tensorboardX/utils.py:65: DeprecationWarning: `newshape` keyword argument is deprecated, use `shape=...` or pass shape positionally instead. (deprecated in NumPy 2.1)
    V = np.reshape(V, newshape=(t, n_rows * h, n_cols * w, c))

tests/test_utils.py::UtilsTest::test_prepare_video
  /nix/var/nix-build-python3.12-tensorboardx-2.6.2.drv-0/source/tests/test_utils.py:27: DeprecationWarning: `newshape` keyword argument is deprecated, use `shape=...` or pass shape positionally instead. (deprecated in NumPy 2.1)
    V_before = np.reshape(V_before, newshape=(10, -1))

tests/test_utils.py::UtilsTest::test_prepare_video
  /nix/var/nix-build-python3.12-tensorboardx-2.6.2.drv-0/source/tests/test_utils.py:28: DeprecationWarning: `newshape` keyword argument is deprecated, use `shape=...` or pass shape positionally instead. (deprecated in NumPy 2.1)
    V_after = np.reshape(V_after, newshape=(10, -1))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_multiprocess_write.py::GlobalWriterTest::test_flush - EOFError
FAILED tests/test_multiprocess_write.py::GlobalWriterTest::test_flush_after_close - EOFError
FAILED tests/test_multiprocess_write.py::GlobalWriterTest::test_writer - EOFError
=========== 3 failed, 68 passed, 4 deselected, 10 warnings in 53.10s ===========
```
