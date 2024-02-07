From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.23 -> 0.4.24
Date: Wed, 07 Feb 2024 14:42:09 +0000
Message-ID: <286948.rc1481581057@nixpkgs.nixlore.dev>
In-Reply-To: <286948.rc1481541254@nixpkgs.nixlore.dev>
References: <286948@nixpkgs.nixlore.dev> <286948.rc1481541254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286948#discussion_r1481581057
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix

Not a regression compared to master:
- aarch64-darwin has been failing to evaluate: https://hydra.nixos.org/job/nixpkgs/trunk/python311Packages.jaxlib.aarch64-darwin
- x86_64-darwin fails with a dependency: https://hydra.nixos.org/job/nixpkgs/trunk/python311Packages.jaxlib.x86_64-darwin
