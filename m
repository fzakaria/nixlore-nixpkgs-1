From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox-lxc: allow importing module without activation
Date: Thu, 16 Nov 2023 14:54:16 +0000
Message-ID: <267764.c1814614000@nixpkgs.nixlore.dev>
In-Reply-To: <267764@nixpkgs.nixlore.dev>
References: <267764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267764#issuecomment-1814614000
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you share samples of your code? Something minimal that reproduces the infinite recursion. You can also verify that this is not a module-specific issue by replacing `proxmox-lxc.nix` with `amazon-image.nix`. You should still run into the same infinite recursion.
