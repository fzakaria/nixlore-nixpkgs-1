From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot build cabal-install
Date: Tue, 13 Aug 2024 07:03:43 +0000
Message-ID: <333921.c2285493933@nixpkgs.nixlore.dev>
In-Reply-To: <333921@nixpkgs.nixlore.dev>
References: <333921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333921#issuecomment-2285493933
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> x86_64 system on the latest version of unstable nixpkgs

When you have trouble building a package, please, please, please make sure you give the exact commit of Nixpkgs you're using.

On nixpkgs-unstable e1d92cda6fd1bcec60e4938ce92fcee619eea793 x86_64-linux, cabal-install is available from hydra, so it is definitely buildable:

```console
$ nix-build -A cabal-install
these 25 paths will be fetched (18.56 MiB download, 89.30 MiB unpacked):
...
  /nix/store/133z8zilcav6b03bw6sp4fc5a2v72fb9-cabal-install-3.12.1.0
...
```
