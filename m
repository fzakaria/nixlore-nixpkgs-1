From: "skoove" <skoove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Protonup-qt does not start
Date: Sat, 08 Jun 2024 22:18:17 +0000
Message-ID: <316005.c2156207530@nixpkgs.nixlore.dev>
In-Reply-To: <316005@nixpkgs.nixlore.dev>
References: <316005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316005#issuecomment-2156207530
X-GitHub-Login: skoove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i am also having the same issue

```
[zie@nixos:~/.dotfiles]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.11 (Vicuña), 24.11.20240605.e8057b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/8s55w0927lh3mdbkxf434zb0c5hqsz8z-source`
 ```
 
 forgot to add, im on x11 with i3-gaps
