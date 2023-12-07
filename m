From: "Xyz00777" <Xyz00777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immersed-vr from unstable fails to run
Date: Thu, 07 Dec 2023 23:10:01 +0000
Message-ID: <267408.c1846245800@nixpkgs.nixlore.dev>
In-Reply-To: <267408@nixpkgs.nixlore.dev>
References: <267408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267408#issuecomment-1846245800
X-GitHub-Login: Xyz00777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have an other problem but would also like to acompany you.
i used `nix-shell -p immersed-vr libva-utils linuxPackages.v4l2loopback` to run it temporar. But i still get the following two errors:
![Screenshot_20231208_000826](https://github.com/NixOS/nixpkgs/assets/52142054/f511a675-7d33-4ada-b40f-75263d2bd953)
if i click OK i get the following error:
![Screenshot_20231208_000915](https://github.com/NixOS/nixpkgs/assets/52142054/133bcb3d-8c01-453d-87a5-6090a725abd8)

My environment is:
`nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.05 (Uakari), 24.05pre552293.5a09cb4b393d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(xyz00777): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos``
