From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyobjc-core: init at 10.3.1
Date: Fri, 22 Nov 2024 11:01:47 +0000
Message-ID: <358063.c2493487550@nixpkgs.nixlore.dev>
In-Reply-To: <358063@nixpkgs.nixlore.dev>
References: <358063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358063#issuecomment-2493487550
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Executing unittestCheckPhase
2024-11-22 11:01:04.320 python3.12[68975:231545759] XType: com.apple.fonts is not accessible.
2024-11-22 11:01:04.320 python3.12[68975:231545759] XType: XTFontStaticRegistry is enabled.
2024-11-22 11:01:15.103 python3.12[68975:231545759] -[__NSCFType pointSize]: unrecognized selector sent to instance 0x6000030886c0
Traceback (most recent call last):
  File "<frozen runpy>", line 198, in _run_module_as_main
  File "<frozen runpy>", line 88, in _run_code
  File "/nix/store/zyak8iqzh1ww83qa4sqwwz3qax0lrky7-python3-3.12.7/lib/python3.12/unittest/__main__.py", line 18, in <module>
    main(module=None)
  File "/nix/store/zyak8iqzh1ww83qa4sqwwz3qax0lrky7-python3-3.12.7/lib/python3.12/unittest/main.py", line 105, in __init__
    self.runTests()
  File "/nix/store/zyak8iqzh1ww83qa4sqwwz3qax0lrky7-python3-3.12.7/lib/python3.12/unittest/main.py", line 281, in runTests
    self.result = testRunner.run(self.test)
                  ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zyak8iqzh1ww83qa4sqwwz3qax0lrky7-python3-3.12.7/lib/python3.12/unittest/runner.py", line 240, in run
    test(result)
  File "/nix/store/zyak8iqzh1ww83qa4sqwwz3qax0lrky7-python3-3.12.7/lib/python3.12/unittest/suite.py", line 84, in __call__
    return self.run(*args, **kwds)
           ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zyak8iqzh1ww83qa4sqwwz3qax0lrky7-python3-3.12.7/lib/python3.12/unittest/suite.py", line 122, in run
    test(result)
  File "/nix/store/zyak8iqzh1ww83qa4sqwwz3qax0lrky7-python3-3.12.7/lib/python3.12/unittest/suite.py", line 84, in __call__
    return self.run(*args, **kwds)
           ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zyak8iqzh1ww83qa4sqwwz3qax0lrky7-python3-3.12.7/lib/python3.12/unittest/suite.py", line 122, in run
    test(result)
  File "/nix/store/zyak8iqzh1ww83qa4sqwwz3qax0lrky7-python3-3.12.7/lib/python3.12/unittest/suite.py", line 84, in __call__
    return self.run(*args, **kwds)
           ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zyak8iqzh1ww83qa4sqwwz3qax0lrky7-python3-3.12.7/lib/python3.12/unittest/suite.py", line 122, in run
    test(result)
  File "/nix/store/zyak8iqzh1ww83qa4sqwwz3qax0lrky7-python3-3.12.7/lib/python3.12/unittest/case.py", line 690, in __call__
    return self.run(*args, **kwds)
           ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/4x0n3j7gh0di0h9mr5a93r1q3z2nzq44-python3.12-pyobjc-core-10.3.1/lib/python3.12/site-packages/PyObjCTools/TestSupport.py", line 1414, in run
    cls.sharedApplication()
ValueError: NSInvalidArgumentException - -[__NSCFType pointSize]: unrecognized selector sent to instance 0x6000030886c0
error: builder for '/nix/store/jly4z1v62y7sa210g29nlr5nqmm7m0gs-python3.12-pyobjc-core-10.3.1.drv' failed with exit code 1;
       last 25 log lines:
       >     self.result = testRunner.run(self.test)
       >                   ^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/zyak8iqzh1ww83qa4sqwwz3qax0lrky7-python3-3.12.7/lib/python3.12/unittest/runner.py", line 240, in run
       >     test(result)
       >   File "/nix/store/zyak8iqzh1ww83qa4sqwwz3qax0lrky7-python3-3.12.7/lib/python3.12/unittest/suite.py", line 84, in __call__
       >     return self.run(*args, **kwds)
       >            ^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/zyak8iqzh1ww83qa4sqwwz3qax0lrky7-python3-3.12.7/lib/python3.12/unittest/suite.py", line 122, in run
       >     test(result)
       >   File "/nix/store/zyak8iqzh1ww83qa4sqwwz3qax0lrky7-python3-3.12.7/lib/python3.12/unittest/suite.py", line 84, in __call__
       >     return self.run(*args, **kwds)
       >            ^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/zyak8iqzh1ww83qa4sqwwz3qax0lrky7-python3-3.12.7/lib/python3.12/unittest/suite.py", line 122, in run
       >     test(result)
       >   File "/nix/store/zyak8iqzh1ww83qa4sqwwz3qax0lrky7-python3-3.12.7/lib/python3.12/unittest/suite.py", line 84, in __call__
       >     return self.run(*args, **kwds)
       >            ^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/zyak8iqzh1ww83qa4sqwwz3qax0lrky7-python3-3.12.7/lib/python3.12/unittest/suite.py", line 122, in run
       >     test(result)
       >   File "/nix/store/zyak8iqzh1ww83qa4sqwwz3qax0lrky7-python3-3.12.7/lib/python3.12/unittest/case.py", line 690, in __call__
       >     return self.run(*args, **kwds)
       >            ^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/4x0n3j7gh0di0h9mr5a93r1q3z2nzq44-python3.12-pyobjc-core-10.3.1/lib/python3.12/site-packages/PyObjCTools/TestSupport.py", line 1414, in run
       >     cls.sharedApplication()
       > ValueError: NSInvalidArgumentException - -[__NSCFType pointSize]: unrecognized selector sent to instance 0x6000030886c0
       For full logs, run 'nix log /nix/store/jly4z1v62y7sa210g29nlr5nqmm7m0gs-python3.12-pyobjc-core-10.3.1.drv'.
```
