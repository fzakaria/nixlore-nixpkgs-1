From: "nhasian" <nhasian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mysql-workbench
Date: Tue, 23 Jan 2024 23:59:28 +0000
Message-ID: <281112.c1907114728@nixpkgs.nixlore.dev>
In-Reply-To: <281112@nixpkgs.nixlore.dev>
References: <281112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281112#issuecomment-1907114728
X-GitHub-Login: nhasian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building mysql-workbench again today but it is still failing. Is it building properly for you? Or is it something on my end?

output of `nix-shell -p nix-info --run "nix-info -m"`

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.0, NixOS, 24.05 (Uakari), 24.05pre567746.317484b1ead8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
