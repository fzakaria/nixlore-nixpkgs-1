From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nspawn: cgroupsv2 by default
Date: Sun, 07 Jul 2024 16:38:13 +0000
Message-ID: <321935.c2212503606@nixpkgs.nixlore.dev>
In-Reply-To: <321935@nixpkgs.nixlore.dev>
References: <321935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321935#issuecomment-2212503606
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/198526 did set this in [nixos/modules/virtualisation/nixos-containers.nix](https://github.com/NixOS/nixpkgs/pull/198526/files#diff-9f35243fa1e67cb77387bca245d3bc5011b08ed64326772fb9190a35df438cab)`, so doing the same here is probably fine. I'd still like this to be a bit smarter.

Considering we also do bind-mount `/nix/var/nix/profiles/system` into the container in both places, extending systemd to look there is probably fine (?)
