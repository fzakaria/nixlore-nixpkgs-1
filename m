From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-stage-1: Do not run code from stage 2 until it's actually time to switch-root.
Date: Tue, 12 Nov 2024 00:18:06 +0000
Message-ID: <355166.c2469337678@nixpkgs.nixlore.dev>
In-Reply-To: <355166@nixpkgs.nixlore.dev>
References: <355166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355166#issuecomment-2469337678
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test activation-etc-overlay-mutable activation-etc-overlay-immutable systemd-initrd-simple
