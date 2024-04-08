From: "jotapesse" <jotapesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insync first start GUI can't open web browser to setup account, no icon on panel
Date: Mon, 08 Apr 2024 08:32:19 +0000
Message-ID: <264124.c2042171135@nixpkgs.nixlore.dev>
In-Reply-To: <264124@nixpkgs.nixlore.dev>
References: <264124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264124#issuecomment-2042171135
X-GitHub-Login: jotapesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, just updated everything and rebooted the system. I'm now on:
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.4, NixOS, 24.05 (Uakari), 24.05pre608655.ff0dbd94265a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
With KDE Plasma 6.0.3:
```
Operating System: NixOS 24.05
KDE Plasma Version: 6.0.3
KDE Frameworks Version: 6.0.0
Qt Version: 6.6.3
Kernel Version: 6.8.4 (64-bit)
Graphics Platform: Wayland
```
And insync version:
```
$ insync version
3.8.7.50516
```

⚠️ But still the same KIO Client error as reported above. Are you not able to replicate this behaviour? Something missing on my system?
