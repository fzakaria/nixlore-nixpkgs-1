From: "lzslab" <lzslab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvswitch-dpdk add mellanox cx6-lx switchdev port failed
Date: Fri, 27 Sep 2024 03:13:07 +0000
Message-ID: <344769.c2378323011@nixpkgs.nixlore.dev>
In-Reply-To: <344769@nixpkgs.nixlore.dev>
References: <344769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344769#issuecomment-2378323011
X-GitHub-Login: lzslab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, I do not have a CX6-LX NIC, or any other Mellanox NICs that support switchdev, so I cannot reproduce the problem. I only have a CX3 which works well with OVS-DPDK.
> 
> If possible, please try running OVS-DPDK using another Linux distro, and see if the NIC can be used in this case. This will help us find out if it's an issue with OVS-DPDK, or an issue with packaging in nixpkgs.

Hi, CX6 legacy mode work fine,too.

I tried it in ubuntu 24.04, inbox mlx5_core and repo ovs-dpdk, it work fine.
