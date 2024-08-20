From: "rsareth" <rsareth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS SSM agent can not get instance credentials when any docker container is running
Date: Tue, 20 Aug 2024 19:05:29 +0000
Message-ID: <330622.c2299565569@nixpkgs.nixlore.dev>
In-Reply-To: <330622@nixpkgs.nixlore.dev>
References: <330622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330622#issuecomment-2299565569
X-GitHub-Login: rsareth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am facing the same issue. I discovered that just today! The ssm agent is in version 3.3.484.

**Metadata**
```shell
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.45, NixOS, 24.05 (Uakari), 24.05.3914.c3d4ac725177`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
