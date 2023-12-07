From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] default-gcc-version: 12 -> 13 if !isDarwin && !isAarch64
Date: Thu, 07 Dec 2023 04:11:42 +0000
Message-ID: <268097.c1844281669@nixpkgs.nixlore.dev>
In-Reply-To: <268097@nixpkgs.nixlore.dev>
References: <268097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268097#issuecomment-1844281669
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hrm, `pycairo` does not build with `gcc13` but it is unclear how to pin back its `stdenv` since it uses `buildPythonPackage`.
> 
> [`master`/pkgs/development/interpreters/python/mk-python-derivation.nix#L105-L106](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/mk-python-derivation.nix?rgh-link-date=2023-11-24T12%3A54%3A52Z#L105-L106)
> 
> Does that help?

Does it build now?
