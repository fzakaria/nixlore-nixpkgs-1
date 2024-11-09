From: "JoeyEamigh" <JoeyEamigh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage2: ensure / is owned by root
Date: Sat, 09 Nov 2024 23:03:15 +0000
Message-ID: <320643.c2466491282@nixpkgs.nixlore.dev>
In-Reply-To: <320643@nixpkgs.nixlore.dev>
References: <320643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320643#issuecomment-2466491282
X-GitHub-Login: JoeyEamigh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it's helpful, I am also seeing this happen when using [`nixos/lib/make-btrfs-fs.nix`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/lib/make-btrfs-fs.nix) then flashing the image to a partition. It also appears to make `/nix` and `/bin` owned by `1000:100`.
