From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrpc: 3.4.0 -> 3.5.0; add systemd user service
Date: Tue, 29 Oct 2024 01:00:50 +0000
Message-ID: <351774.c2442954162@nixpkgs.nixlore.dev>
In-Reply-To: <351774@nixpkgs.nixlore.dev>
References: <351774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351774#issuecomment-2442954162
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you share your `nix-info -m`? I can steadily reproduce this bug. Here is mine:

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.05 (Uakari), 24.05.5993.cd3e8833d706`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 
This Linux kernel shouldn't matter because I tried both 6.1 and 6.6 (I cannot try newer kernels because nvidia-x11 fails to build).

If you are also using the nixos-24.05 channel, could you try upgrading it? Sorry for bothering.
