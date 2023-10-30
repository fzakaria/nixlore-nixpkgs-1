From: "jotapesse" <jotapesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insync first start GUI can't open web browser to setup account, no icon on panel
Date: Mon, 30 Oct 2023 23:07:25 +0000
Message-ID: <264124.c1786183559@nixpkgs.nixlore.dev>
In-Reply-To: <264124@nixpkgs.nixlore.dev>
References: <264124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264124#issuecomment-1786183559
X-GitHub-Login: jotapesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated recently to latest NixOS unstable updates. Same issue, no changes.

OS: NixOS 23.11 (unstable)
KDE Plasma Version: 5.27.9
KDE Frameworks Version: 5.110.0
Qt Version: 5.15.10
Windows system: Wayland
NixOS Package: [insync](https://search.nixos.org/packages?channel=unstable&show=insync&from=0&size=50&sort=relevance&type=packages&query=insync) installed via nixos/configuration.nix
Default Web browser: Google Chrome

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.9, NixOS, 23.11 (Tapir), 23.11pre541036.63678e9f3d3a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
