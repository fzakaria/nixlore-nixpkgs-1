From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iina: open from finder closes files immediately
Date: Mon, 05 May 2025 22:12:34 +0000
Message-ID: <403084.c2852456768@nixpkgs.nixlore.dev>
In-Reply-To: <403084@nixpkgs.nixlore.dev>
References: <403084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403084#issuecomment-2852456768
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the long wait. I can't reproduce this behavior, is it still broken for you?


```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - nixpkgs: `/nix/store/707m8gfbdyxhg1sgkiw5x9zh84ya012r-source`
$ nix shell github:nixos/nixpkgs/master#iina
$ which iina
/nix/store/izsnfn64k28qnd48x3745zc1l79gjjj4-iina-1.3.5/bin/iina
$ iina https://youtu.be/dQw4w9WgXcQ
$ # also tested with a local webm file, works just fine
```
