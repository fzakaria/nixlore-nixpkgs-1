From: "edermats32" <edermats32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] czkawka-full: "init"
Date: Fri, 13 Sep 2024 18:42:01 +0000
Message-ID: <339359.c2349857261@nixpkgs.nixlore.dev>
In-Reply-To: <339359@nixpkgs.nixlore.dev>
References: <339359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339359#issuecomment-2349857261
X-GitHub-Login: edermats32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> # in checkout of nixpkgs repo:
> nix-shell -p nixpkgs-review --run "nixpkgs-review pr 339359"
> ./results/czkawka-full/bin/czkawka_gui
> ```

@AndersonTorres 
I complied it and ran it as instructed above.
I can confirm that finding similar videos now works even if the system previously did not have ffmpeg installed.
The system i tested on:

```
nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.46, NixOS, 24.05 (Uakari), 24.05.4169.797f7dc49e0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
