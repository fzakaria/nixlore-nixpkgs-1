From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cobang: add support for aarch64-linux
Date: Thu, 01 Aug 2024 23:55:17 +0000
Message-ID: <326368.c2264234818@nixpkgs.nixlore.dev>
In-Reply-To: <326368@nixpkgs.nixlore.dev>
References: <326368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326368#issuecomment-2264234818
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To fix it, I suggest you remove from:
> 
> > pkgs/development/python-modules/python-zbar/default.nix
> 
> The lines:
> 
> ```
>   # distutils usage in setup.py
>   disabled = pythonAtLeast "3.12";
> ```
> 
> Then, it builds fine.
> 
> This also means an extra commit:
> 
>     * `python312Packages.python-zbar: fix build`

I hope I understood your instructions correctly 😇
