From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.v4l2loopback: unstable-2023-11-23 -> 0.12.7-unstable-2024-02-12
Date: Wed, 13 Mar 2024 10:32:53 +0000
Message-ID: <295569.c1994064205@nixpkgs.nixlore.dev>
In-Reply-To: <295569@nixpkgs.nixlore.dev>
References: <295569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295569#issuecomment-1994064205
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the linux_latest_libre failure is unrelated.

```
$ nix log /nix/store/bci7my6wydx161z3lp2mwfp61bag3xk4-linux-6.8-libre-src.drv
command is now failing try again with '/nix/store/bci7my6wydx161z3lp2mwfp61bag3xk4-linux-6.8-libre-src.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/snqmwdskgnbbg45wc4492dp7r64xrgak-linux-6.8.tar.xz
source root is linux-6.8
setting SOURCE_DATE_EPOCH to timestamp 1710103089 of file linux-6.8/virt/lib/irqbypass.c
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
/nix/store/v099hqvw5z87423p4hz1vfhzaqa07dii-stdenv-linux/setup: line 1579: /nix/store/8hl4dj1zyn07zgjpw880iw9dx128s78z-branches-r19500/6.8/deblob-6.8: No such file or directory
```
