From: "panicrune" <panicrune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbox: don't force use of sudo in netbox-manage
Date: Mon, 23 Jun 2025 11:56:36 +0000
Message-ID: <419237.c2996192579@nixpkgs.nixlore.dev>
In-Reply-To: <419237@nixpkgs.nixlore.dev>
References: <419237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419237#issuecomment-2996192579
X-GitHub-Login: panicrune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is this even necessary for module changes that don't touch pkgs?
anyway:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- nixos-install-tools

  :white_check_mark: 1 package built:

- nixpkgs-manual
