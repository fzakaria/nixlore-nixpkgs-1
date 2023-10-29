From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nuitka: 1.1.5 -> 1.8.4
Date: Sun, 29 Oct 2023 03:25:54 +0000
Message-ID: <264023.c1783987646@nixpkgs.nixlore.dev>
In-Reply-To: <264023@nixpkgs.nixlore.dev>
References: <264023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264023#issuecomment-1783987646
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you also update the format, nativeBuildInputs, propagatedBuildInputs? I would like to enable pythonImportsCheck and checkPhase. I could not get the test passed on darwin.
> 
> related PRs #242426 #253880

according to the tests, nuitka is slow. lots of lines like:
```
CPython took 0.01s vs 1.53s Nuitka.
```
but tests do pass on x64 linux and #263242 builds and runs. no idea about darwin.
