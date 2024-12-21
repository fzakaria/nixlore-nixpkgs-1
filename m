From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.picos: fix build
Date: Sat, 21 Dec 2024 13:24:55 +0000
Message-ID: <365343.c2558122105@nixpkgs.nixlore.dev>
In-Reply-To: <365343@nixpkgs.nixlore.dev>
References: <365343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365343#issuecomment-2558122105
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/h0csjgxrh8s5l1gxk4jv5mms9x3nyisf-python3.11-picos-2.5.drv' failed with exit code 1;
       last 25 log lines:
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > ======================================================================
       > FAIL: Doctests of problem.py: Problem.add_variable
       > ----------------------------------------------------------------------
       > Traceback (most recent call last):
       >   File "/nix/store/nmqxyr00in2arwrq5qd1qipsanz1yrn5-python3-3.11.10/lib/python3.11/doctest.py", line 2243, in runTest
       >     raise self.failureException(self.format_failure(new.getvalue()))
       > AssertionError: Failed doctest test for picos.modeling.problem.Problem.add_variable
       >   File "/build/source/picos/modeling/problem.py", line 2133, in add_variable
       >
       > ----------------------------------------------------------------------
       > File "/build/source/picos/modeling/problem.py", line 2179, in picos.modeling.problem.Problem.add_variable
       > Failed example:
       >     P.variables
       > Expected:
       >     mappingproxy(OrderedDict({'x': <3×1 Real Variable: x>}))
       > Got:
       >     mappingproxy(OrderedDict([('x', <3×1 Real Variable: x>)]))
       >
       >
       > ----------------------------------------------------------------------
       > Ran 274 tests in 410.616s
       >
       > FAILED (failures=1, skipped=48)
```
