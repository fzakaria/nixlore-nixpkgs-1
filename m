From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_rpi5: init at 6.1.63-stable_20231123
Date: Sun, 28 Jan 2024 10:08:12 +0000
Message-ID: <284391.c1913541953@nixpkgs.nixlore.dev>
In-Reply-To: <284391@nixpkgs.nixlore.dev>
References: <284391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284391#issuecomment-1913541953
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's this note in linux-kernels.nix about not adding new vendor kernels:

>     # NOTE: PLEASE DO NOT ADD NEW VENDOR KERNELS TO NIXPKGS.
>     # New vendor kernels should go to nixos-hardware instead.
>     # e.g. https://github.com/NixOS/nixos-hardware/tree/master/microsoft/surface/kernel
