From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localsend: fails to launch
Date: Sun, 13 Oct 2024 21:32:25 +0000
Message-ID: <348345.c2409139172@nixpkgs.nixlore.dev>
In-Reply-To: <348345@nixpkgs.nixlore.dev>
References: <348345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348345#issuecomment-2409139172
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't repro this. Starts just fine for me in nix-shell and from systemPackages. I'm on Plasma 6, what DE/WM are you using? Are you on the latest version for your channel?
```
- system: `"x86_64-linux"`
 - host os: `Linux 6.10.9-zen1, NixOS, 24.11 (Vicuna), 24.11.20240928.19d2ec0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"home-manager, nixos"`
 - channels(ben): `"home-manager-23.05.tar.gz"`
 - nixpkgs: `/nix/store/398hb0mcjwzrlv1jha7cv7lzvmcqwryz-source`
```
