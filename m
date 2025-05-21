From: "Tommimon" <Tommimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic-screenshot: Window capture crashes immediatelly
Date: Wed, 21 May 2025 16:21:11 +0000
Message-ID: <409441.c2898541417@nixpkgs.nixlore.dev>
In-Reply-To: <409441@nixpkgs.nixlore.dev>
References: <409441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409441#issuecomment-2898541417
X-GitHub-Login: Tommimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Great! Can you run the following commands?
>
> ```
> nix eval .#nixosConfigurations.<HOST>.config.xdg.portal.configPackages
> ```
This command gives:
```
[ «derivation /nix/store/x05n20l4ccz0s7ajm2ziflvy3pvffb8q-xdg-desktop-portal-cosmic-1.0.0-alpha.7.drv» ]
```
> ```
> nix eval .#nixosConfigurations.<HOST>.config.xdg.portal.extraPortals
> ```
And the second one gives:
```
[ «derivation /nix/store/x05n20l4ccz0s7ajm2ziflvy3pvffb8q-xdg-desktop-portal-cosmic-1.0.0-alpha.7.drv» «derivation /nix/store/mbrwf38hzgd90j2989bfggc7wg2wik2c-xdg-desktop-portal-gtk-1.15.3.drv» «derivation /nix/store/6js67zap99gkixcarjck53idxwvv54jb-gnome-keyring-48.0.drv» ]
```
