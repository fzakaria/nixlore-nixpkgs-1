From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heygpt: 0.4.0 -> 0.4.1
Date: Wed, 08 Nov 2023 01:35:48 +0000
Message-ID: <264805.c1800862738@nixpkgs.nixlore.dev>
In-Reply-To: <264805@nixpkgs.nixlore.dev>
References: <264805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264805#issuecomment-1800862738
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Me and at least 1 other person are getting this:
```console
$ nix build nixpkgs-unstable\#heygpt
error: hash mismatch in fixed-output derivation '/nix/store/q7fj9z13pcj9fij6mazyfkccmd6hlc83-source.drv':
         specified: sha256-gTyjj7NND5IYtnXhc454cWSzhAE+DwfPRGEWrHH+GNM=
            got:    sha256-oP0yIdYytXSsbZ2pNaZ8Rrak1qJsudTe/oP6dGncGUM=
error: 1 dependencies of derivation '/nix/store/skbzjy97lwcbpzkr677ivl1j29bswsm4-heygpt-0.4.1.drv' failed to build
```
