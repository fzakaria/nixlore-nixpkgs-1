From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.miraie-ac: init at 1.1.1
Date: Fri, 25 Jul 2025 23:12:12 +0000
Message-ID: <422479.c3120645069@nixpkgs.nixlore.dev>
In-Reply-To: <422479@nixpkgs.nixlore.dev>
References: <422479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422479#issuecomment-3120645069
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This version is only relevant for Python 3.3, which does not include asyncio in its stdlib. 

https://pypi.org/project/asyncio/

```nix
pythonRemoveDeps = [ "asyncio" ];
```
