From: "mfiumara" <mfiumara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-arm-embedded-13: Python in gdb is broken, `import subprocess` fails
Date: Wed, 30 Oct 2024 16:02:45 +0000
Message-ID: <303651.c2447646074@nixpkgs.nixlore.dev>
In-Reply-To: <303651@nixpkgs.nixlore.dev>
References: <303651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303651#issuecomment-2447646074
X-GitHub-Login: mfiumara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > IMO the solution should be to remove the python dependency altogether from gcc-arm-embedded if it is not required.
> 
> It is required for `arm-none-eabi-gdb-py`

But not for `arm-none-eabi-gdb`. Currently the package is broken for users who do not need python support.

I am new to nix, but is there an option to build the package either with or without python support?
