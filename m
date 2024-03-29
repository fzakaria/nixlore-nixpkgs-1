From: "AldebaraanMKII" <AldebaraanMKII@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Geary doesn`t get removed when included in excludePackages
Date: Fri, 29 Mar 2024 01:19:41 +0000
Message-ID: <299877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299877
X-GitHub-Login: AldebaraanMKII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using cinnamon, adding geary to excludePackages list doesn`t remove it after building the configuration:

  environment.cinnamon.excludePackages = [
    pkgs.gnome.geary
  ];

I didn`t test other DEs that have it by default.
	
### Steps To Reproduce
Steps to reproduce the behavior:
1. add  pkgs.gnome.geary to environment.cinnamon.excludePackages list
2. build your config
3. log out and in

### Expected behavior
That it gets removed like the other packages in the list

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.79, NixOS, 23.11 (Tapir), 23.11.4835.c8e74c2f83fe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299877
