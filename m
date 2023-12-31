From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.pytest-mock
Date: Sun, 31 Dec 2023 19:41:34 +0000
Message-ID: <277591.c1873024188@nixpkgs.nixlore.dev>
In-Reply-To: <277591@nixpkgs.nixlore.dev>
References: <277591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277591#issuecomment-1873024188
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Python 3.12 support on master is not yet stable.

I'm not entirely sure what "stable" means in this context. Not yet stable as in "not in a stable release e.g. `release-23.11`"? Or just a general "not working quite right" status? I just noted that it was no longer listed as a python312.rcX and didn't see any warnings when I run

```console
$ nix run nixpkgs#python312 -- --version
Python 3.12.1
```

How can I tell whether a package in master is "stable"?

(Was good for me to read a bit more about the staging process: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging)
