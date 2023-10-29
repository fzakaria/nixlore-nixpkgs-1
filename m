From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: talosctl go vendor FOD fails to assemble with go 1.20, worked with 1.19
Date: Sun, 29 Oct 2023 11:43:10 +0000
Message-ID: <264127.c1784079070@nixpkgs.nixlore.dev>
In-Reply-To: <264127@nixpkgs.nixlore.dev>
References: <264127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264127#issuecomment-1784079070
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails for me on master (245bad8).

![image](https://github.com/NixOS/nixpkgs/assets/17461028/f01b8d3d-7fc0-4c71-9cd6-b934e0ea4e40)

```sh
󰄛 /nixos on  main took 16s 
at 12:41   ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.58, NixOS, 23.11 (Tapir), 23.11.20231026.63678e9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/nix/store/4jfc6vrkmq7z5pb651jh5b4kra5f1kwp-source`
```
