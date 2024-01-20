From: "tcurdt" <tcurdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/podman: open firewall for aardvark-dns
Date: Sat, 20 Jan 2024 23:08:27 +0000
Message-ID: <281186.c1902355827@nixpkgs.nixlore.dev>
In-Reply-To: <281186@nixpkgs.nixlore.dev>
References: <281186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281186#issuecomment-1902355827
X-GitHub-Login: tcurdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am confused - should this be in unstable now?

```
# nix run nixpkgs#nix-info -- -m
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.69-hardened1, NixOS, 24.05 (Uakari), 24.05.20240119.bbe7d8f`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `""`
 - nixpkgs: `not found`
```
```
jq -r '.nodes.nixpkgs.locked.rev' flake.lock
bbe7d8f876fbbe7c959c90ba2ae2852220573261
```
