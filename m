From: "jee-mj" <jee-mj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lmstudio: build fails with hash-mismatch
Date: Fri, 31 May 2024 17:52:21 +0000
Message-ID: <315452.c2142725914@nixpkgs.nixlore.dev>
In-Reply-To: <315452@nixpkgs.nixlore.dev>
References: <315452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315452#issuecomment-2142725914
X-GitHub-Login: jee-mj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting errors building when I add the package to my [flake => (configuration.nix, home-manager) dotfiles](https://github.com/jee-mj/dotFiles) too!
```sh
 mj@URIEL-WS  ~/dotFiles  sudo nixos-rebuild boot --flake ~/dotFiles
building the system configuration...
trace: warning: cudaPackages.autoAddDriverRunpath is deprecated, use pkgs.autoAddDriverRunpath instead
error: hash mismatch in fixed-output derivation '/nix/store/2b5p9x00myfkpaill9dk8qviyjma3hkq-LM_Studio-0.2.22.AppImage.drv':
         specified: sha256-hcV8wDhulFAxHDBDKicpEGovwcsn9RaIi/idUz+YzD8=
            got:    sha256-HoAVUU5Z5ueGMSybhT0OKV611v1yU5am0wy0GsCUmvk=
error: 1 dependencies of derivation '/nix/store/46f5lrm3b40mi42vi0aiydbbw5vmzirz-lmstudio-0.2.22-extracted.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a0p284bbsmx7spkmnjc83419r5i51zyq-lmstudio-0.2.22.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ldwd6i79ml6mb0m2w02p4jnsrhv8r5w1-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/38b9s372nvvwvb4nmjp8qz8l8afwprc5-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/09p5g89f81gqwhh44is3d1sxk44ylkjl-nixos-system-URIEL-WS-24.11.20240529.ad57eef.drv' failed to build
```
