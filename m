From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.osxphotos: init at 0.68.2; python312Packages.{strpdatetime,rich-theme-manager,objexplore,bpylist2,pycodestyle}: init
Date: Mon, 22 Jul 2024 01:07:35 +0000
Message-ID: <326978.c2241864656@nixpkgs.nixlore.dev>
In-Reply-To: <326978@nixpkgs.nixlore.dev>
References: <326978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326978#issuecomment-2241864656
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 326978` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python311Packages.pytest-pycodestyle
- python311Packages.pytest-pycodestyle.dist
- python312Packages.pytest-pycodestyle
- python312Packages.pytest-pycodestyle.dist

  16 packages built:

- python311Packages.bpylist2
- python311Packages.bpylist2.dist
- python311Packages.osxphotos
- python311Packages.osxphotos.dist
- python311Packages.rich-theme-manager
- python311Packages.rich-theme-manager.dist
- python311Packages.strpdatetime
- python311Packages.strpdatetime.dist
- python312Packages.bpylist2
- python312Packages.bpylist2.dist
- python312Packages.osxphotos
- python312Packages.osxphotos.dist
- python312Packages.rich-theme-manager
- python312Packages.rich-theme-manager.dist
- python312Packages.strpdatetime
- python312Packages.strpdatetime.dist

current error:
```
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for pytest_pycodestyle-2.3.1-py3-none-any.whl
       >   - pytest not installed
```
un-addressed comments:
* https://github.com/NixOS/nixpkgs/pull/326978#discussion_r1685796478
* https://github.com/NixOS/nixpkgs/pull/326978#pullrequestreview-2190385900
