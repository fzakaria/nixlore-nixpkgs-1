From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warp-terminal: crash when opening on wayland
Date: Tue, 07 May 2024 21:09:08 +0000
Message-ID: <309938.c2099314284@nixpkgs.nixlore.dev>
In-Reply-To: <309938@nixpkgs.nixlore.dev>
References: <309938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309938#issuecomment-2099314284
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in #308877, I tried running `warp-terminal` (`0.2024.04.30.08.02.stable_02`) on KDE Wayland and everything works as expected

```
❯ nix-shell -p nix-info --run "nix-info -m"               
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.25, NixOS, 24.05 (Uakari), 24.05.20240408.4cba8b5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```
