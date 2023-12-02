From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immersed-vr from unstable fails to run
Date: Sat, 02 Dec 2023 13:58:12 +0000
Message-ID: <267408.c1837154982@nixpkgs.nixlore.dev>
In-Reply-To: <267408@nixpkgs.nixlore.dev>
References: <267408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267408#issuecomment-1837154982
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran `nix-shell -I nixpkgs=channel:nixpkgs-unstable -p immersed-vr --run immersed-vr` and there was no error. Try running the command again. Maybe the reason is that `libgpg-error` was not written to the `pkgs/build-support/appimage/default.nix`. I don't know the date and time it was written...

My environment is here by running `nix-shell -p nix-info --run "nix-info -m"`
```txt
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 23.11 (Tapir), 23.11.928.50aa30a13c4a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
