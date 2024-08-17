From: "incansvl" <incansvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The KDE 6(.1) package lacks an option to set the default keyboard layout
Date: Sat, 17 Aug 2024 15:45:43 +0000
Message-ID: <335268.c2294895602@nixpkgs.nixlore.dev>
In-Reply-To: <335268@nixpkgs.nixlore.dev>
References: <335268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335268#issuecomment-2294895602
X-GitHub-Login: incansvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.44, NixOS, 24.11 (Vicuna), 24.11pre665011.a58bc8ad7796`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager-24.05.tar.gz, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
