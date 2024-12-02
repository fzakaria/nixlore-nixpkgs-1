From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.sh (test timeout)
Date: Mon, 02 Dec 2024 06:27:10 +0000
Message-ID: <360987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360987
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

1. build python312Packages.sh

## Build log

Build Log
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/pmhb4ha0kzjjw7kyxkw5r75sizgm8f6h-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tox.ini
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
[1m* Building wheel...[0m
[1m[92mSuccessfully built [4msh-2.0.7-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sh-2.0.7-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed sh-2.0.7-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/d9g7qzw0wrkn9n4n6wa8d5mixh61qmfy-python3.12-sh-2.0.7
checking for references to /build/ in /nix/store/d9g7qzw0wrkn9n4n6wa8d5mixh61qmfy-python3.12-sh-2.0.7...
patching script interpreter paths in /nix/store/d9g7qzw0wrkn9n4n6wa8d5mixh61qmfy-python3.12-sh-2.0.7
stripping (with command strip and flags -S -p) in  /nix/store/d9g7qzw0wrkn9n4n6wa8d5mixh61qmfy-python3.12-sh-2.0.7/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/qnd5k2bdq8jzprn5gfy8cnrnmvw4mz99-python3.12-sh-2.0.7-dist
checking for references to /build/ in /nix/store/qnd5k2bdq8jzprn5gfy8cnrnmvw4mz99-python3.12-sh-2.0.7-dist...
patching script interpreter paths in /nix/store/qnd5k2bdq8jzprn5gfy8cnrnmvw4mz99-python3.12-sh-2.0.7-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
[1m============================= test session starts ==============================[0m
platform linux -- Python 3.12.7, pytest-8.3.3, pluggy-1.5.0
rootdir: /build/source
configfile: pyproject.toml
[1mcollecting ... [0m[1m
collected 179 items / 5 deselected / 174 selected                              [0m

tests/sh_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31mF[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m [ 31%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m [ 72%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                          [100%][0m

=================================== FAILURES ===================================
[31m[1m________________ FunctionalTests.test_done_callback_no_deadlock ________________[0m

self = <tests.sh_test.FunctionalTests testMethod=test_done_callback_no_deadlock>

        def test_done_callback_no_deadlock(self):
            import time
    
            py = create_tmp_test(
                """
    from sh import sleep
    
    def done(cmd, success, exit_code):
        print(cmd, success, exit_code)
    
    sleep('1', _done=done)
    """
            )
    
            p = python(py.name, _bg=True, _timeout=2)
    
            # do a little setup to prove that a command with a _done callback is run
            # in the background
            wait_start = time.time()
>           p.wait()

[1m[31mtests/sh_test.py[0m:2702: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self =  True 0
, timeout = None

    def wait(self, timeout=None):
        """waits for the running command to finish.  this is called on all
        running commands, eventually, except for ones that run in the background
    
        if timeout is a number, it is the number of seconds to wait for the process to
        resolve. otherwise block on wait.
    
        this function can raise a TimeoutException, either because of a `_timeout` on
        the command itself as it was
        launched, or because of a timeout passed into this method.
        """
        if not self._waited_until_completion:
            # if we've been given a timeout, we need to poll is_alive()
            if timeout is not None:
                waited_for = 0
                sleep_amt = 0.1
                alive = False
                exit_code = None
                if timeout < 0:
                    raise RuntimeError("timeout cannot be negative")
    
                # while we still have time to wait, run this loop
                # notice that alive and exit_code are only defined in this loop, but
                # the loop is also guaranteed to run, defining them, given the
                # constraints that timeout is non-negative
                while waited_for <= timeout:
                    alive, exit_code = self.process.is_alive()
    
                    # if we're alive, we need to wait some more, but let's sleep
                    # before we poll again
                    if alive:
                        time.sleep(sleep_amt)
                        waited_for += sleep_amt
    
                    # but if we're not alive, we're done waiting
                    else:
                        break
    
                # if we've made it this far, and we're still alive, then it means we
                # timed out waiting
                if alive:
                    raise TimeoutException(None, self.ran)
    
                # if we didn't time out, we fall through and let the rest of the code
                # handle exit_code. notice that we set _waited_until_completion here,
                # only if we didn't time out. this allows us to re-wait again on
                # timeout, if we catch the TimeoutException in the parent frame
                self._waited_until_completion = True
    
            else:
                exit_code = self.process.wait()
                self._waited_until_completion = True
    
            if self.process.timed_out:
                # if we timed out, our exit code represents a signal, which is
                # negative, so let's make it positive to store in our
                # TimeoutException
>               raise TimeoutException(-exit_code, self.ran)
[1m[31mE               sh.TimeoutException[0m

[1m[31msh.py[0m:796: TimeoutException
[33m=============================== warnings summary ===============================[0m
tests/sh_test.py: 165 warnings
  /build/source/sh.py:1980: DeprecationWarning: This process (pid=153) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

tests/sh_test.py::FunctionalTests::test_async_iter_exc
  /build/source/tests/sh_test.py:1786: DeprecationWarning: There is no current event loop
    loop = asyncio.get_event_loop()

tests/sh_test.py::FunctionalTests::test_done_cb_exc
  /nix/store/cpjx816zlf5iswfhnq00g782m95372fl-python3.12-pytest-8.3.3/lib/python3.12/site-packages/_pytest/threadexception.py:82: PytestUnhandledThreadExceptionWarning: Exception in thread background thread for pid 264
  
  Traceback (most recent call last):
    File "/nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
      self.run()
    File "/nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/lib/python3.12/threading.py", line 1012, in run
      self._target(*self._args, **self._kwargs)
    File "/build/source/sh.py", line 1639, in wrap
      fn(*rgs, **kwargs)
    File "/build/source/sh.py", line 2641, in background_thread
      handle_exit_code(exit_code)
    File "/build/source/sh.py", line 2332, in fn
      return self.command.handle_command_exit_code(exit_code)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File "/build/source/sh.py", line 826, in handle_command_exit_code
      raise exc
  sh.ErrorReturnCode_1: 
  
    RAN: /nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/bin/python3.12 /build/tmpr3trpkvn
  
    STDOUT:
  
  
    STDERR:
  
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/sh_test.py::FunctionalTests::test_done_cb_exc
  /nix/store/cpjx816zlf5iswfhnq00g782m95372fl-python3.12-pytest-8.3.3/lib/python3.12/site-packages/_pytest/runner.py:539: ResourceWarning: unclosed file <_io.FileIO name='/build/tmpr3trpkvn' mode='rb+' closefd=True>
    if list(self.stack.keys()) == needed_collectors[: len(self.stack)]:
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/sh_test.py::FunctionalTests::test_signal_exception
  /nix/store/cpjx816zlf5iswfhnq00g782m95372fl-python3.12-pytest-8.3.3/lib/python3.12/site-packages/_pytest/threadexception.py:82: PytestUnhandledThreadExceptionWarning: Exception in thread background thread for pid 279
  
  Traceback (most recent call last):
    File "/nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
      self.run()
    File "/nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/lib/python3.12/threading.py", line 1012, in run
      self._target(*self._args, **self._kwargs)
    File "/build/source/sh.py", line 1639, in wrap
      fn(*rgs, **kwargs)
    File "/build/source/sh.py", line 2641, in background_thread
      handle_exit_code(exit_code)
    File "/build/source/sh.py", line 2332, in fn
      return self.command.handle_command_exit_code(exit_code)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File "/build/source/sh.py", line 826, in handle_command_exit_code
      raise exc
  sh.SignalException_SIGTERM: 
  
    RAN: /nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/bin/python3.12 /build/tmp61lyre3h
  
    STDOUT:
  
  
    STDERR:
  
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/sh_test.py::FunctionalTests::test_exit_code_with_hasattr
  /nix/store/cpjx816zlf5iswfhnq00g782m95372fl-python3.12-pytest-8.3.3/lib/python3.12/site-packages/_pytest/threadexception.py:82: PytestUnhandledThreadExceptionWarning: Exception in thread background thread for pid 324
  
  Traceback (most recent call last):
    File "/nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
      self.run()
    File "/nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/lib/python3.12/threading.py", line 1012, in run
      self._target(*self._args, **self._kwargs)
    File "/build/source/sh.py", line 1639, in wrap
      fn(*rgs, **kwargs)
    File "/build/source/sh.py", line 2641, in background_thread
      handle_exit_code(exit_code)
    File "/build/source/sh.py", line 2332, in fn
      return self.command.handle_command_exit_code(exit_code)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File "/build/source/sh.py", line 826, in handle_command_exit_code
      raise exc
  sh.ErrorReturnCode_3: 
  
    RAN: /nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/bin/python3.12 /build/tmpb12nuik2
  
    STDOUT:
  
  
    STDERR:
  
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/sh_test.py::FunctionalTests::test_stdout_callback_kill
  /nix/store/cpjx816zlf5iswfhnq00g782m95372fl-python3.12-pytest-8.3.3/lib/python3.12/site-packages/_pytest/threadexception.py:82: PytestUnhandledThreadExceptionWarning: Exception in thread background thread for pid 436
  
  Traceback (most recent call last):
    File "/nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
      self.run()
    File "/nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/lib/python3.12/threading.py", line 1012, in run
      self._target(*self._args, **self._kwargs)
    File "/build/source/sh.py", line 1639, in wrap
      fn(*rgs, **kwargs)
    File "/build/source/sh.py", line 2641, in background_thread
      handle_exit_code(exit_code)
    File "/build/source/sh.py", line 2332, in fn
      return self.command.handle_command_exit_code(exit_code)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File "/build/source/sh.py", line 826, in handle_command_exit_code
      raise exc
  sh.SignalException_SIGKILL: 
  
    RAN: /nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/bin/python3.12 -u /build/tmpwd4y15va
  
    STDOUT:
  
  
    STDERR:
  
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/sh_test.py::FunctionalTests::test_fg_exc
  <frozen os>:888: DeprecationWarning: This process (pid=153) is multi-threaded, use of fork() may lead to deadlocks in the child.

tests/sh_test.py::FunctionalTests::test_signal_group
  /nix/store/cpjx816zlf5iswfhnq00g782m95372fl-python3.12-pytest-8.3.3/lib/python3.12/site-packages/_pytest/threadexception.py:82: PytestUnhandledThreadExceptionWarning: Exception in thread background thread for pid 845
  
  Traceback (most recent call last):
    File "/nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
      self.run()
    File "/nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/lib/python3.12/threading.py", line 1012, in run
      self._target(*self._args, **self._kwargs)
    File "/build/source/sh.py", line 1639, in wrap
      fn(*rgs, **kwargs)
    File "/build/source/sh.py", line 2641, in background_thread
      handle_exit_code(exit_code)
    File "/build/source/sh.py", line 2332, in fn
      return self.command.handle_command_exit_code(exit_code)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File "/build/source/sh.py", line 826, in handle_command_exit_code
      raise exc
  sh.SignalException_SIGKILL: 
  
    RAN: /nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/bin/python3.12 /build/tmp0nqdx12h
  
    STDOUT:
  849
  845
  
  
    STDERR:
  
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/sh_test.py::FunctionalTests::test_timeout_wait
  /nix/store/cpjx816zlf5iswfhnq00g782m95372fl-python3.12-pytest-8.3.3/lib/python3.12/site-packages/_pytest/threadexception.py:82: PytestUnhandledThreadExceptionWarning: Exception in thread background thread for pid 854
  
  Traceback (most recent call last):
    File "/nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
      self.run()
    File "/nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/lib/python3.12/threading.py", line 1012, in run
      self._target(*self._args, **self._kwargs)
    File "/build/source/sh.py", line 1639, in wrap
      fn(*rgs, **kwargs)
    File "/build/source/sh.py", line 2641, in background_thread
      handle_exit_code(exit_code)
    File "/build/source/sh.py", line 2332, in fn
      return self.command.handle_command_exit_code(exit_code)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File "/build/source/sh.py", line 826, in handle_command_exit_code
      raise exc
  sh.SignalException_SIGKILL: 
  
    RAN: /nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/bin/python3.12 /build/tmp0nqdx12h
  
    STDOUT:
  858
  854
  
  
    STDERR:
  
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/sh_test.py::FunctionalTests::test_unchecked_pipeline_failure
  /nix/store/cpjx816zlf5iswfhnq00g782m95372fl-python3.12-pytest-8.3.3/lib/python3.12/site-packages/_pytest/threadexception.py:82: PytestUnhandledThreadExceptionWarning: Exception in thread background thread for pid 900
  
  Traceback (most recent call last):
    File "/nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
      self.run()
    File "/nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/lib/python3.12/threading.py", line 1012, in run
      self._target(*self._args, **self._kwargs)
    File "/build/source/sh.py", line 1639, in wrap
      fn(*rgs, **kwargs)
    File "/build/source/sh.py", line 2641, in background_thread
      handle_exit_code(exit_code)
    File "/build/source/sh.py", line 2332, in fn
      return self.command.handle_command_exit_code(exit_code)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File "/build/source/sh.py", line 826, in handle_command_exit_code
      raise exc
  sh.ErrorReturnCode_2: 
  
    RAN: /nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/bin/python3.12 /build/tmp35rbhwbw
  
    STDOUT:
  
  
    STDERR:
  
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/sh_test.py::FunctionalTests::test_stdout_callback_terminate
  /nix/store/cpjx816zlf5iswfhnq00g782m95372fl-python3.12-pytest-8.3.3/lib/python3.12/site-packages/_pytest/threadexception.py:82: PytestUnhandledThreadExceptionWarning: Exception in thread background thread for pid 1001
  
  Traceback (most recent call last):
    File "/nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
      self.run()
    File "/nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/lib/python3.12/threading.py", line 1012, in run
      self._target(*self._args, **self._kwargs)
    File "/build/source/sh.py", line 1639, in wrap
      fn(*rgs, **kwargs)
    File "/build/source/sh.py", line 2641, in background_thread
      handle_exit_code(exit_code)
    File "/build/source/sh.py", line 2332, in fn
      return self.command.handle_command_exit_code(exit_code)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File "/build/source/sh.py", line 826, in handle_command_exit_code
      raise exc
  sh.SignalException_SIGTERM: 
  
    RAN: /nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/bin/python3.12 -u /build/tmpixsitxcx
  
    STDOUT:
  
  
    STDERR:
  
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/sh_test.py::FunctionalTests::test_fg_alternative
  /nix/store/cpjx816zlf5iswfhnq00g782m95372fl-python3.12-pytest-8.3.3/lib/python3.12/site-packages/_pytest/threadexception.py:82: PytestUnhandledThreadExceptionWarning: Exception in thread STDIN thread for pid 1021
  
  Traceback (most recent call last):
    File "/nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
      self.run()
    File "/nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/lib/python3.12/threading.py", line 1012, in run
      self._target(*self._args, **self._kwargs)
    File "/build/source/sh.py", line 1639, in wrap
      fn(*rgs, **kwargs)
    File "/build/source/sh.py", line 2591, in input_thread
      done = stdin.write()
             ^^^^^^^^^^^^^
    File "/build/source/sh.py", line 2904, in write
      chunk = self.get_chunk()
              ^^^^^^^^^^^^^^^^
    File "/build/source/sh.py", line 2845, in fn
      chunk = stdin.read(bufsize)
              ^^^^^^^^^^^^^^^^^^^
    File "/nix/store/cpjx816zlf5iswfhnq00g782m95372fl-python3.12-pytest-8.3.3/lib/python3.12/site-packages/_pytest/capture.py", line 209, in read
      raise OSError(
  OSError: pytest: reading from stdin while output is captured!  Consider using `-s`.
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/sh_test.py::FunctionalTests::test_unchecked_producer_failure
  /nix/store/cpjx816zlf5iswfhnq00g782m95372fl-python3.12-pytest-8.3.3/lib/python3.12/site-packages/_pytest/threadexception.py:82: PytestUnhandledThreadExceptionWarning: Exception in thread background thread for pid 1043
  
  Traceback (most recent call last):
    File "/nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
      self.run()
    File "/nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/lib/python3.12/threading.py", line 1012, in run
      self._target(*self._args, **self._kwargs)
    File "/build/source/sh.py", line 1639, in wrap
      fn(*rgs, **kwargs)
    File "/build/source/sh.py", line 2641, in background_thread
      handle_exit_code(exit_code)
    File "/build/source/sh.py", line 2332, in fn
      return self.command.handle_command_exit_code(exit_code)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File "/build/source/sh.py", line 826, in handle_command_exit_code
      raise exc
  sh.ErrorReturnCode_2: 
  
    RAN: /nix/store/hq4aq0nqy34v4g0izrpwcvs8aci772bh-python3-3.12.7/bin/python3.12 /build/tmp2ygsts_l
  
    STDOUT:
  
  
    STDERR:
  
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
[36m[1m=========================== short test summary info ============================[0m
[31mFAILED[0m tests/sh_test.py::[1mFunctionalTests::test_done_callback_no_deadlock[0m - sh.TimeoutException
[31m= [31m[1m1 failed[0m, [32m172 passed[0m, [33m1 skipped[0m, [33m5 deselected[0m, [33m178 warnings[0m[31m in 74.89s (0:01:14)[0m[31m =[0m
```
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.05 (Uakari), 24.05.20241109.fd66cd1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`

## Notify maintainers

@siriobalmelli

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360987
