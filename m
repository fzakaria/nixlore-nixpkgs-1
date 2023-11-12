From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Konsole colorscheme and profiles shown twice
Date: Sun, 12 Nov 2023 15:14:42 +0000
Message-ID: <266938.c1807155591@nixpkgs.nixlore.dev>
In-Reply-To: <266938@nixpkgs.nixlore.dev>
References: <266938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266938#issuecomment-1807155591
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, that's weird, I can't reproduce this on my system?

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.61, NixOS, 23.11 (Tapir), 23.11.20231104.85f1ba3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `""`
 - channels(mikael): `""`
 - nixpkgs: `/nix/store/kcmipm57ph9bpzz8bs80iiijiwbyzwy3-source`
```
![20231112_16h15m55s_grim](https://github.com/NixOS/nixpkgs/assets/34864484/27fbf1b2-c2b6-4e73-ac04-839c960dcd67)
