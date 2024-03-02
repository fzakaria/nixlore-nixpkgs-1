From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.pyarrow
Date: Sat, 02 Mar 2024 17:30:51 +0000
Message-ID: <292832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292832
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `python312Packages.pyarrow` (currently on staging-next)

### Build log
```
pyarrow> -- Found Python3: /nix/store/dqsflsigjcxisziiynrxlbsm2y71m4bq-python3-3.12.2/bin/python3.12 (found version "3.12.2") found components: Interpreter Development.Module NumPy 
pyarrow> CMake Error at cmake_modules/FindPython3Alt.cmake:77 (message):
pyarrow>   Python 3 config failure:
pyarrow> 
pyarrow>   Traceback (most recent call last):
pyarrow> 
pyarrow>     File "<string>", line 1, in <module>
pyarrow> 
pyarrow>   ModuleNotFoundError: No module named 'distutils'
pyarrow> 
pyarrow> Call Stack (most recent call first):
pyarrow>   CMakeLists.txt:262 (find_package)
pyarrow> 
pyarrow> 
pyarrow> -- Configuring incomplete, errors occurred!
pyarrow> error: command '/nix/store/9walp7knvqvmnpp9pqwjsdpnx2524ack-cmake-3.28.3/bin/cmake' failed with exit code 1
```
### Additional context
Upstream provides Python 3.12 wheels on PyPi. https://pypi.org/project/pyarrow/

I need this for home-assistants Python 3.12 migration by end of March 2024 at the latest.

### Notify maintainers

@cpcloud @veprbl

### Metadata
Issue exists on c15db11bbf7f8597d7ec9f35aea4c7dea05f5b6c

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292832
