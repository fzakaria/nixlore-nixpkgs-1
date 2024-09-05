From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add support for more assemblers in pwntools
Date: Thu, 05 Sep 2024 05:55:41 +0000
Message-ID: <339556.c2330661883@nixpkgs.nixlore.dev>
In-Reply-To: <339556@nixpkgs.nixlore.dev>
References: <339556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339556#issuecomment-2330661883
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about adding binutils to the original pwntools? I'm not familiar with this tool, so if it's better to have pwntools-full as a separate package, then leave it as is.

Unfortunately it's not really practical to include binutils in the original pwntools.

Pwntools is a python-package that uses source distribution and depends on you to install the binutils you need for your projects. They [have documentation](https://docs.pwntools.com/en/latest/install/binutils.html) for how to install the binutils on ubuntu, Mac OS X and for how to build them manually.
