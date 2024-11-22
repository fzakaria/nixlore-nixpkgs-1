From: "IamTheCarl" <IamTheCarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.unordered-containers checks are freezing
Date: Fri, 22 Nov 2024 15:05:30 +0000
Message-ID: <349053.c2493967262@nixpkgs.nixlore.dev>
In-Reply-To: <349053@nixpkgs.nixlore.dev>
References: <349053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349053#issuecomment-2493967262
X-GitHub-Login: IamTheCarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am encountering this issue as I try to build an installer image for a 32bit system.
I do not have obs-vkcapture installed. My environment is running in an LXC container (it's a build grunt) so I'm wondering if it's something in the kernel that causes the issue.

Here is the output of `nix-shell -p nix-info --run "nix-info -m"`.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12-4-pve, NixOS, 24.05 (Uakari), 24.05.6668.e8c38b73aeb2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
