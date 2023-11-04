From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions: init at 0.4.4
Date: Sat, 04 Nov 2023 01:56:59 +0000
Message-ID: <265056.c1793297275@nixpkgs.nixlore.dev>
In-Reply-To: <265056@nixpkgs.nixlore.dev>
References: <265056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265056#issuecomment-1793297275
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you can do something similar to [`glasgow.nix`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/hardware/glasgow.nix)? Would also ensure that the `plugdev` group exists.
