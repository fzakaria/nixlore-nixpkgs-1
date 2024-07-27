From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trace: warning while doing nix-env -u
Date: Sat, 27 Jul 2024 07:19:45 +0000
Message-ID: <306276.c2253879348@nixpkgs.nixlore.dev>
In-Reply-To: <306276@nixpkgs.nixlore.dev>
References: <306276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306276#issuecomment-2253879348
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as far as i can recall, i started seeing this only after i added the `nvtopPackages.nvidia` in my etc/**/configuration.nix file.

```console
$ sudo nixos-rebuild test
building Nix...
building the system configuration...
trace: warning: cudaPackages.autoAddDriverRunpath is deprecated, use pkgs.autoAddDriverRunpath instead
stopping the following units: accounts-daemon.service
```


```console
$ nix-shell --version
nix-shell (Nix) 2.18.2

$ nix-info
system: "x86_64-linux", 
multi-user?: yes, 
version: nix-env (Nix) 2.18.2, 
nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos
```
