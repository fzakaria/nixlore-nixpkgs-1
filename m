From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel: Support for Snapdragon X Elite based devices
Date: Wed, 25 Jun 2025 21:44:48 +0000
Message-ID: <399704.c3006267105@nixpkgs.nixlore.dev>
In-Reply-To: <399704@nixpkgs.nixlore.dev>
References: <399704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399704#issuecomment-3006267105
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW the long‐standing policy of the kernel maintainers in Nixpkgs has been to not accept new downstream kernel forks and that they should go to nixos-hardware or similar instead. So first‐class support in the official NixOS images will only come with support in the upstream Linux kernel.
