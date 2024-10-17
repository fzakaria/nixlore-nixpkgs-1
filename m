From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lcov-cobertura: fix missing distutils at runtime
Date: Thu, 17 Oct 2024 17:50:33 +0000
Message-ID: <349333.c2420145820@nixpkgs.nixlore.dev>
In-Reply-To: <349333@nixpkgs.nixlore.dev>
References: <349333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349333#issuecomment-2420145820
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I get:

```console
[jkolb@nixos:~/nixpkgs]$ nix run .#legacyPackages.x86_64-linux.python3Packages.lcov-cobertura
warning: Git tree '/home/jkolb/nixpkgs' is dirty

    Converts LCOV coverage data to Cobertura-compatible XML for reporting.

    Usage:
        lcov_cobertura.py lcov-file.dat
        lcov_cobertura.py lcov-file.dat -b src/dir -e test.lib -o path/out.xml

    By default, XML output will be written to ./coverage.xml
```
