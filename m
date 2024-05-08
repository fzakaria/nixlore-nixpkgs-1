From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loading "libpcsclite_real.so.1" failed: Seems to affect sudo and polkit in GNome
Date: Wed, 08 May 2024 03:35:44 +0000
Message-ID: <309158.c2099676428@nixpkgs.nixlore.dev>
In-Reply-To: <309158@nixpkgs.nixlore.dev>
References: <309158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309158#issuecomment-2099676428
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yshui Can confirm this aswell. Tried to update my flake earlier and noticed my Yubikey no longer functioned with gpg with this in the logs when I run `gpg --card-status`
```
May 07 22:33:39 yoganova gpg-agent[4913]: scdaemon[4913]: pcsc_establish_context failed: internal error (0x80100001)
```

Affected version info
```
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.9, NixOS, 24.05 (Uakari), 24.05.20240507.951e023`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/cx3n6rqiyyf1zjclyz341h09dbb4s5f4-source`
```
