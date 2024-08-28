From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhcpcd: harden and run as unprivileged user
Date: Wed, 28 Aug 2024 19:29:38 +0000
Message-ID: <336988.c2316100436@nixpkgs.nixlore.dev>
In-Reply-To: <336988@nixpkgs.nixlore.dev>
References: <336988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336988#issuecomment-2316100436
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uninsane 

> NetworkManager defaults to its own internal dhcp client, but does expose a config option to instead use dhcpcd. in nixos, that's:
>
>networking.networkmanager.dhcp = "dhcpcd";

I run `nixosTests.networking.networkmanager` with `networking.networkmanager.dhcp = "dhcpc"` and it passed.
In any case, I think it's a pretty uncommon setting.
