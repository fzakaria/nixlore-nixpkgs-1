From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxd: use networkd for DHCP/RA
Date: Mon, 12 Feb 2024 00:08:07 +0000
Message-ID: <287270.c1937923630@nixpkgs.nixlore.dev>
In-Reply-To: <287270@nixpkgs.nixlore.dev>
References: <287270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287270#issuecomment-1937923630
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so i misread, its just for vms? we have eth0 and enp5s0 as interfaces names. if both these changes are for virtual machines, the interface name should be the same, while we have different ones right now?
