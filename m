From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: clr-6.3.3 is not allowed to refer to ...
Date: Fri, 20 Jun 2025 17:05:03 +0000
Message-ID: <417992.c2992280046@nixpkgs.nixlore.dev>
In-Reply-To: <417992@nixpkgs.nixlore.dev>
References: <417992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417992#issuecomment-2992280046
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw it has reached nixpkgs-unstable too, I updated my system today:

```building the system configuration...
error: output '/nix/store/a4as8jqxmdr9ay76n88lgplbs2mw40ij-clr-6.3.3-icd' is not allowed to refer to the following paths:
         /nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0
error: 1 dependencies of derivation '/nix/store/avdf62y7fbswnw6ipvwrwcdxnrnr2j25-graphics-drivers.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z7f80b40nv7nrgd45rbklnwjmscd7zaj-nixos-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fsdl1rafc62m4dr7dwvddq4lqn0j0zv2-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xl7yfhvda4cqrik4w5x6klyn1bbd8wrm-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/02g1g17dl53h9pd1iwz2vq4vw08xdbs2-nixos-system-nixos-25.11.20250619.08f2208.drv' failed to build
Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/home/bs/.config/nixos-config#nixosConfigurations."nixos".config.system.build.toplevel', '--show-trace', '--no-link']' returned non-zero exit status 1.
```

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.11 (Xantusia), 25.11.20250617.9e83b64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/ny8c07vsrfwcb1c4i3jcpbi3qi4w9wy6-source`
