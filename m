From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn: 2.5.8 -> 2.6.8
Date: Thu, 21 Dec 2023 06:36:28 +0000
Message-ID: <268146.c1865622669@nixpkgs.nixlore.dev>
In-Reply-To: <268146@nixpkgs.nixlore.dev>
References: <268146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268146#issuecomment-1865622669
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.initrd-network-openvpn` on aarch64-linux was [already failing](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.initrd-network-openvpn.aarch64-linux) with timeout before this, so it seems unrelated with this change. Same for [`systemd-initrd-networkd-openvpn`](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.systemd-initrd-networkd-openvpn.aarch64-linux). In fact, it seems to have never worked at all. I can't test on those platforms, so I have disabled those platforms for now.
