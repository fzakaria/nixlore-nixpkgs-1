From: "szaffarano" <szaffarano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plymouth breaks terminal/X11 with nvidia on NixOS 23.11
Date: Mon, 01 Jan 2024 19:13:13 +0000
Message-ID: <274491.c1873444521@nixpkgs.nixlore.dev>
In-Reply-To: <274491@nixpkgs.nixlore.dev>
References: <274491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274491#issuecomment-1873444521
X-GitHub-Login: szaffarano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got the same issue on a Dell Inspiron laptop with a hybrid GPU and also fails when I disable both the Nouveau and Nvidia drivers to use the Intel GPU. Workaround so far: stop using Plymouth 🥲 

```sh
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8-zen1, NixOS, 24.05 (Uakari), 24.05.20231227.cfc3698`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/lf2dq57rqn8d03ybrxxi6l8gg27a4av0-source`
 ```

Thanks
