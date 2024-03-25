From: "malt3" <malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mkosi: 20.2 -> 22; use --replace-fail on substituteInPlace
Date: Mon, 25 Mar 2024 08:10:50 +0000
Message-ID: <297122.c2017433006@nixpkgs.nixlore.dev>
In-Reply-To: <297122@nixpkgs.nixlore.dev>
References: <297122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297122#issuecomment-2017433006
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 297122` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- mkosi-full
- mkosi-full.dist
- mkosi-full.man

  3 packages built:

- mkosi
- mkosi.dist
- mkosi.man

More info:
```
Running phase: patchPhase
substituteStream(): ERROR: pattern /usr/share/ovmf/x64/OVMF_VARS.fd doesn't match anything in file 'mkosi/qemu.py'
/nix/store/c8dj731bkcdzhgrpawhc8qvdgls4xfjv-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
```
